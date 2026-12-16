# Copyright Advanced Micro Devices, Inc.
# SPDX-License-Identifier: MIT

from typing import Callable
from superasm.kernel import KernelFile, kernel, DbgOptions
from superasm.gen.cdna3_isa import * # Global free function ISA
from superasm.gen.cdna3_regs import m0, exec
from superasm.regs import sregs, vregs, accregs
from superasm.std.cdna3.lib import StdLib
from superasm.std.generic import align_up
from superasm.amdhsa import VGprWorkItemID, SGprWorkGroupID

CNT_WV: int                      = 4
SUB_X: int                       = 32
SUB_D: int                       = 256
CNT_TG_STRIDE: int               = 16*CNT_WV                         #since tiled into 16(h_dim)*64(dim), and use 4 waves
CNT_D_ADDR: int                  = SUB_D//CNT_WV//16
CNT_X_Q: int                     = SUB_X//16            
DENO_FP8: int                    = 0x43700000                        #240

gemm0_SUB_K: int                 = 256
gemm2_SUB_N: int                 = SUB_D
Bpp: int                         = 1                                 #bytes per point
PF_Bs: int                       = 2                                 #prefetch blk of QRLseD

##### non-tuned macro///////////////////////////////
blk_32x256_mem_ld_insts: int     = 32*256*Bpp//256//4                  
blk_32x256_lds_rd_insts: int     = 32*256*Bpp//1024                   
blk_32x256_pad: int              = 32 *4                             #32DW
blk_32x256_size: int             = 32*256*Bpp + blk_32x256_pad
X_Q_lds_size: int                = 64*4*4
xq_lds_rd_inst: int              = 4
xq_blk_32x256_mem_ld_insts: int  = 1                                 
sz_vXQ: int                      = (32//16)*(256//128)               
guq_blk_256xSUB_GU_mem_ld_insts: int = 1                             
sz_vGUQ: int                         = 1                             

DQ_32x256_mem_ld_insts: int      = 1
blk_32x256_cvt_insts: int        = 32*256//4//64//2                  
R_32x256_lds_wr_insts: int       = 32*256*2//4//4//64//2             
R_32x256_lds_rd_insts: int       = R_32x256_lds_wr_insts*2           
R_32x256_mem_atomic_insts: int   = R_32x256_lds_rd_insts             

vs_CD: int                       = 4
vs_AB: int                       = 2

#LDS addr definition//////////
LDS_X_BASE: int                  = 0
LDS_X_SIZE: int                  = (blk_32x256_size+X_Q_lds_size)*PF_Bs             #4160DW
LDS_GMAX_BASE: int               = LDS_X_BASE        + LDS_X_SIZE
LDS_GMAX_SIZE: int               = CNT_WV*SUB_X*4*4                  #512DW
LDS_G_RSP_BASE: int              = LDS_GMAX_BASE     + LDS_GMAX_SIZE

LDS_R_BLK_SIZE: int              = (16*64//2 + 8*4)*8*4               #4352DW
LDS_R_SIZE: int                  = LDS_R_BLK_SIZE

class RoundTo(Enum):
    NearestEven = 0
    NearestAway = 1
    Zero = 2

class Activation(Enum):
    Silu = 0
    Gelu = 1

@kernel(
        workgroup_size=CNT_WV*64,
        lds_size=64*1024,
        enable_tid=VGprWorkItemID.X,
        enable_bid=SGprWorkGroupID.X | SGprWorkGroupID.Y | SGprWorkGroupID.Z,
        dbg_options=DbgOptions.Non)
def fmoe_variant(func: Function, sub_gu: int = 256, rdm: RoundTo = RoundTo.NearestAway, activation: Activation = Activation.Silu, use_vskip: bool = False, gemm2_opt: bool = True):
    std: StdLib = StdLib(func)
    SUB_GU: int = sub_gu
    RDM: RoundTo = rdm
    ACTIVATION: Activation = activation
    USE_VSKIP: bool = use_vskip
    GEMM2_OPT: bool = gemm2_opt

    CNT_GU_ADDR: int                 = SUB_GU//CNT_TG_STRIDE
    CNT_D_HDIM_BLKS: int             = SUB_GU//64           
    CNT_GU_Q: int                    = SUB_GU//128           

    GU_256xSUB_GU_mem_ld_insts: int  = 256*SUB_GU*Bpp//1024//4
    D_SUB_GUx256_mem_ld_insts: int   = SUB_GU*256*Bpp//1024//4

    LDS_G_RSP_SIZE: int              = SUB_X*SUB_GU                      #4096DW
    LDS_R_BASE: int                  = LDS_G_RSP_BASE    + LDS_G_RSP_SIZE

    if GEMM2_OPT:
        LDS_R_BASE                  = LDS_G_RSP_BASE        #reuse with G reshape 
        LDS_R_SIZE                  = LDS_R_BLK_SIZE*2      #8704DW

    s = sregs(102)
    v = vregs(256)
    acc = accregs(256)

    # SREG DEF
    s_tg_idx                    = s[2]
    s_tg_idy                    = s[3]
    s_tg_idz                    = s[4]
    s_XQ_buf_inc                = s[3] #reuse s_tg_idx
    s_DQ_buf_inc                = s[3] #reuse s_tg_idx
    s_GUQ_buf_inc               = s[4] #reuse s_tg_idz
    s_eprt_idx                  = s[5]
    s_log2e                     = s[6]
    s_wave_id                   = s[7]
    # 16 byte stride for V#
    s_R_buf                    = s[8:11]
    s_D_buf                    = s[12:15]
    s_DQ_buf                   = s[16:19]
    s_atomic_exec               = s.blocks(start=20, count=8, size=2) # 8 bloocks of 64bit exec mask, overlaps 20-35, use after gemm0
    s_restore_mask              = s[36:37] #overlaps s_GsmQ_buf after gemm0
    s_X_buf                     = s[20:23]
    s_G_buf                     = s[24:27]
    s_XQ_buf                    = s[28:31]
    s_GQ_buf                    = s[32:35]
    s_GsmQ_buf                  = s[36:39] # Not used by this kernel variant
    s_SW_buf                    = s[40:43]
    s_STP_buf                   = s[44:45]
    s_SEP_buf                   = s[46:47]
    s_bf16_cvt                  = s[48:49]
    s_X_lds_wr_base_m0          = s[50:51] 
    s_Xc_buf = s_X_lds_wr_base_m0 #50 re-used
    s_perm0                     = s[52]
    s_perm1                     = s[53] 
    s_perm2                     = s[54]
    s_perm3                     = s[55]
    s_D_buf_inc                 = s[56]
    s_X_buf_inc                 = s[57]
    s_G_buf_inc                 = s[58]
    s_R_buf_inc                 = s[59]
    s_tmp                       = s[60:63]
    s_dim_len                   = s[64]
    s_hidden_len                = s[65]
    s_token_cnt                 = s[66]
    s_eprt_cnt                  = s[67]
    s_Xs                        = s[68]
    s_GUs                       = s[69]
    s_Ds                        = s[70]
    s_Rs                        = s[71]
    s_eGUs                      = s[72]
    s_eDs                       = s[73]
    s_eGUQs                     = s[74]
    s_eDQs                      = s[75]
    s_eGsmQs                    = s[76] # Not used by this kernel variant
    s_XQ_m0_inc                 = s_eGsmQs       #reuse s_eGsmQs
    s_c1                        = s[77]
    s_D_hf_buf_inc              = s[78]
    s_DQ_buf_inc                = s[79]
    s_loop_idx                  = s[80]
    s_loop_cnt                  = s[81]
    s_token_idx                     = s.block(82, 8)
    assert len(s_token_idx) == len(s_atomic_exec)
    s_U_buf_inc                     = s[90]
    s_U_buf                         = s.block(92, 4)

    # ACC_VGPR DEF #######################################################################
    sz_vGU:int                  = SUB_GU*256*Bpp//4//4//64
    v_G: AccRegs                = acc.block(0, sz_vGU) 
    v_U: AccRegs                = acc.block(sz_vGU, sz_vGU)
    # D overlaps with G
    sz_vD:int                   = SUB_GU*256*Bpp//4//4//64
    v_D: Sequence[AccRegs]          = acc.blocks(0, count=2, size=sz_vD) # Down Z TODO: PF_Bs
    ACCREG_END:int              = get_end_index(v_D)

    # VGPR DEF     #######################################################################
    sz_vDQ:int                       = sz_vGUQ
    v_c2                             = v[1]
    v_X_lds_rd                       = v[2]
    v_XQ_lds_rd                      = v[3]
    v_R_lds_wr                       = v[4]
    v_R_lds_rd                       = v[5]
    v_DQ_addr                        = v[6]
    v_XQ_addr                        = v[7:8]
    v_W_addr                         = v[9:10]
    v_GQ_addr                        = v[11:12]
    v_UQ_addr                        = v[13:14] #2 addr in group-k direction
    v_XQ                             = v.blocks(15, PF_Bs, sz_vXQ) # list 2x4
    v_GQ                             = v.block(get_next_index(v_XQ), sz_vGUQ)
    v_DQ                             = v.block(get_start_index(v_GQ), count=sz_vGUQ*2) #overlap with GQ, but size is sz_vGUQ*2
    v_UQ                             = v.block(get_next_index(v_GQ), sz_vGUQ) # overlaps DQ 2nd half, _v_GQ       + sz_vGUQ  

    v_W                              = v.block(get_next_index(v_UQ), 2) # v_UQ       + sz_vGUQ
    v_Max_reg_size:int               = CNT_X_Q*((SUB_GU+64)//128)
    v_Max                            = v.block(align_up(get_next_index(v_W), 2), v_Max_reg_size)
    v_ZdynQ                          = v.block(get_next_index(v_Max), v_Max_reg_size) # same size as vMax
    v_X_addr                         = v.block(get_next_index(v_ZdynQ), 8)
    v_GU_addr                        = v.block(get_next_index(v_X_addr), CNT_GU_ADDR)
    v_D_addr                         = v.block(get_next_index(v_GU_addr), CNT_D_ADDR)
    v_bf16_cvt                       = v.block(get_next_index(v_D_addr), 4)

    v_tmp: VRegs = v.block(align_up(get_next_index(v_bf16_cvt), 2), 4)

    v_R_save_start:int               = 66 # gap of 6 from v_tmp
    v_R_save                         = v.block(v_R_save_start, 16)
    v_R_addr: Sequence[VRegs]        = v.blocks(get_next_index(v_R_save), count=8, size=2) # 8 blocks of 64bit addr
    v_GMAX_reg_size:int              = (SUB_X//16)*CNT_WV*4
    v_GMAX                           = v.block(get_next_index(v_R_addr), v_GMAX_reg_size)
    v_Z_start:int                    = get_next_index(v_GMAX) + 16 # why 16 gap?
    v_Z_reg_size:int                 = SUB_X*SUB_GU//4//64
    v_Z                              = v.block(v_Z_start, v_Z_reg_size)
    sz_vZ:int                        = SUB_X*SUB_GU*Bpp//4//64           # formerly sz_vP
    #reuse this portion 64~127 in GEMM1 
    #same as GEMM0 output size
    v_GM1                            = v.blocks(v_R_save_start, count=2, size=v_Z_reg_size) # cl_gemm0_withup Z / GM1 switcheroo, TODO: PF_Bs
    v_X_R_start: int                = 192 # #FIX to 192, v_Z_start        +v_Z_reg_size
    sz_vX:int                       = SUB_X*256*Bpp//4//64
    v_X                             = v.blocks(v_X_R_start, count=2, size=sz_vX)

    sz_vR:int                       = SUB_X*256//4//64
    v_R                             = v.blocks(v_X_R_start, count=2, size=sz_vR) #reused with X [192] TODO: PF_Bs
    VREG_END:int                    = get_end_index(v_R)

    # LABELS: #######################################################################
    code_exit: str              = "code_exit"
    label_tg_odd: str           = "label_tg_odd"
    label_gemm0: list[str]      = [f"label_gemm0_pi{i}" for i in range(4)]
    label_gemm2: list[str]      = [f"label_gemm2_pi{i}" for i in range(4)]
    label_actv: list[str]       = [f"label_actv_pi{i}" for i in range(4)]
    label_aligned_exit: str     = "label_aligned_exit"
    label_main_loops_exit: str  = "label_main_loops_exit"
    label_nonedim256: str       = "label_nonedim256"

    def load_args():
        # AITER fmoe padds all args to 16 byte
        def ld_int32(sdst: SReg, name: str, num_pad: int = 3):
            s_load_dword(sdst, s[0:1], func.arg_int32(name=name))
            for n in range(num_pad):
                func.arg_int32(name=f"{name}_pad{n}")

        def ld_ptr64(sdst: Sequence[SReg], name: str, is_const: bool = True, num_pad: int = 1):
            s_load_dwordx2(sdst, s[0:1], func.arg_ptr64(name=name, is_const=is_const))
            for n in range(num_pad):
                func.arg_int64(name=f"{name}_pad{n}")
        
        ld_ptr64(s_R_buf[:2],       "R", is_const=False)
        ld_ptr64(s_X_buf[:2],       "X")
        ld_ptr64(s_G_buf[:2],       "G")
        ld_ptr64(s_Xc_buf[:2],      "Xc")
        ld_ptr64(s_D_buf[:2],       "D")
        ld_ptr64(s_XQ_buf[:2],      "XQ")
        ld_ptr64(s_GQ_buf[:2],      "GQ")
        ld_ptr64(s_DQ_buf[:2],      "DQ")
        ld_ptr64(s_GsmQ_buf[:2],    "GsmQ")
        ld_ptr64(s_STP_buf[:2],     "STP")
        ld_ptr64(s_SW_buf[:2],      "SW")
        ld_ptr64(s_SEP_buf[:2],     "SEP")

        ld_int32(s_dim_len,     "dim_len")
        ld_int32(s_hidden_len,  "hidden_dim")
        ld_int32(s_token_cnt,   "token_cnt")
        ld_int32(s_eprt_cnt,    "expert_cnt")
        ld_int32(s_Xs,          "X_stride")
        ld_int32(s_GUs,         "GU_stride")
        ld_int32(s_Ds,          "D_stride")
        ld_int32(s_Rs,          "R_stride")
        ld_int32(s_eGUs,        "expert_GU_stride")
        ld_int32(s_eDs,         "expert_D_stride")
        ld_int32(s_eGUQs,       "expert_GU_quant_stride")
        ld_int32(s_eDQs,        "expert_D_quant_stride")
        ld_int32(s_eGsmQs,      "expert_smooth_quant_stride")

    def extract_thread_block_ids():
        v_lshrrev_b32(    v[1],         10,                     v[0])
        v_lshrrev_b32(    v[2],         10,                     v[1])
        v_and_b32(        v[2],         0x3ff,                  v[2])
        v_and_b32(        v[1],         0x3ff,                  v[1])
        v_and_b32(        v[0],         0x3ff,                  v[0])
        v_lshrrev_b32(    v[3],         6,                      v[0])
        v_and_b32(        v[0],         0x3f,                   v[0])  #change vo to 0-63

        # from now, use _s_tg_idx/y/z as the thread_groupx/y/z
        s_mov_b32(        s_tg_idx, s[2])
        s_mov_b32(        s_tg_idy, s[3])
        s_mov_b32(        s_tg_idz, s[4])

        #in fact, v2 is the waveid in a thread group, move it into _s_wave_id, 
        #after that, v2 is not used any longer.
        v_readfirstlane_b32(   s_wave_id,   v[3])

    Vsrc63_48: int   = 0x00040000
    Vsrc95_64: int   = 0xfffffff0
    Vsrc127_96: int  = 0x00020000
    def setup_mubuf_srsrc():
        s_waitcnt(lgkmcnt(0))
        
        s_and_b32(       s_Xc_buf[1],     s_Xc_buf[1],      0xffff)
        s_load_dword(    s_Xc_buf[0],     s_Xc_buf[:2],      0x0)

        s_and_b32(       s_STP_buf[1],   s_STP_buf[1],    0xffff)
        s_and_b32(       s_SEP_buf[1],   s_SEP_buf[1],    0xffff)
        s_and_b32(       s_R_buf[1],     s_R_buf[1],      0xffff)

        s_mul_i32(       s_tmp[0],  s_token_cnt,   s_Xs)
        s_mul_i32(       s_tmp[1],  s_token_cnt,   4)

        buffers: list[Sequence[SReg]] =[s_X_buf,s_G_buf,s_D_buf,s_SW_buf,s_XQ_buf,s_GQ_buf,s_GsmQ_buf,s_DQ_buf]
        strides: list[int | SReg] = [s_tmp[0]] + 7 * [Vsrc95_64] 
        assert len(buffers) == len(strides)

        for buf, stride in zip(buffers, strides):
            s_mov_b32(buf[2], stride)
        for buf, mask in zip(buffers, [Vsrc127_96] * 8):
            s_mov_b32(buf[3], mask)
        for buf in buffers:
            s_and_b32(buf[1], buf[1], 0xffff)
        for buf, mask in zip(buffers, [Vsrc63_48] * 8):
            s_or_b32(buf[1], buf[1], mask)

        v_accvgpr_write_b32(acc[ACCREG_END], 0)
        v_mov_b32(v[VREG_END], 0)
        s_waitcnt(lgkmcnt(0)) 

    def expert_idx_s_load():
        s_mul_i32(       s_tmp[0],                  s_tg_idy,      4)
        s_add_u32(       s_SEP_buf[0],   s_tmp[0],  s_SEP_buf[0])
        s_addc_u32(      s_SEP_buf[1],   0,       s_SEP_buf[1])  
        s_load_dword(    s_eprt_idx,              s_SEP_buf[:2], 0x0)

    # token_idx_load(_s_token_idx, _v_XQ_addr, _s_STP_buf)
    def token_idx_xaddr_load():
        s_mul_i32(       s_tmp[0],                  s_tg_idy,     SUB_X)
        s_mul_i32(       s_tmp[0],                  4,            s_tmp[0])

        v_and_b32       (v_tmp[0],       0xf,          v[0]) #r_id
        v_lshlrev_b32   (v_tmp[0],       2,            v_tmp[0]) #each thread take 4 bytes
        v_add_u32       (v_tmp[0],       s_tmp[0],       v_tmp[0])

        #+++V_load+++//
        v_mov_b32       (v_tmp[1],       0)
        global_load_dword  (v_XQ_addr[0],   v_tmp[0],  s_STP_buf[:2])

        v_add_u32       (v_tmp[0],       64,                 v_tmp[0]) #next 16 token id
        global_load_dword  (v_XQ_addr[1],   v_tmp[0],  s_STP_buf[:2])

        #get token_idx into SGPR, each wave get 1 in order
        s_mul_i32       (s_tmp[0],                  s_tg_idy,     SUB_X)
        s_add_u32       (s_tmp[0],                  s_wave_id,    s_tmp[0])
        s_mul_i32       (s_tmp[0],                  4,            s_tmp[0])

        s_add_u32       (s_STP_buf[0],   s_tmp[0],       s_STP_buf[0])
        s_addc_u32      (s_STP_buf[1],   0,            s_STP_buf[1])

        #+++S_load+++//
        assert len(s_token_idx) == SUB_X//4
        for i in range(SUB_X//4):
            s_load_dword    (s_token_idx[i], s_STP_buf[:2],     16*i)

        # wait expert_idx and s_token_idx is ready
        s_waitcnt(lgkmcnt(0))

        v_lshlrev_b32    (v_tmp[0],      2,                           v[0]) #each thread take 4 bytes
        for token_idx, Xaddr in zip(s_token_idx, v_X_addr):
            s_and_b32      (token_idx, token_idx,     0x00ffffff)
            s_mul_i32      (s_tmp[0],    token_idx,     s_Xs )
            v_add_u32_e64  (Xaddr,     v_tmp[0],      s_tmp[0])

    def R_32x256_mem_store_addr_gen():
        assert len(s_token_idx) == len(v_R_addr)
        v_lshlrev_b32    (v_tmp[0],      2,                           v[0]) #each thread take 4 bytes
        for token_idx, Raddr in zip(s_token_idx, v_R_addr):
            s_mul_i32      (s_tmp[0],   token_idx,     s_Rs) 
            v_add_u32_e64  (Raddr[0], v_tmp[0],      s_tmp[0])
            v_mov_b32      (Raddr[1], 0)

    def X_lds_m0_write_addr_gen():
        s_mul_i32       (s_tmp[0],        s_wave_id,  blk_32x256_size//4)  #each wave has 8dw padding
        s_add_u32       (s_X_lds_wr_base_m0[0],      LDS_X_BASE,        s_tmp[0])
        assert len(s_X_lds_wr_base_m0) == PF_Bs
        for i in range(1, PF_Bs):
            s_add_u32   (s_X_lds_wr_base_m0[i],      blk_32x256_size+X_Q_lds_size,   s_X_lds_wr_base_m0[i-1])


    def blk_32x256k_lds_rd_addr_gen():
        v_lshrrev_b32    (v_tmp[0],         4,                        v[0]) #h_id
        v_lshlrev_b32    (v_tmp[1],         2,                        v_tmp[0]) #h_id*4

        v_and_b32        (v_tmp[0],         0xf,                      v[0]) #r_id
        v_lshrrev_b32    (v_tmp[2],         2,                        v_tmp[0]) #p_id
        v_lshlrev_b32    (v_tmp[2],         6,                        v_tmp[2]) #p_id*64
        v_add_u32        (v_tmp[1],         v_tmp[2],                 v_tmp[1]) #h_id*4+p_id*64

        v_and_b32        (v_tmp[0],         0x3,                      v[0]) #q_id
        v_mul_i32_i24    (v_tmp[2],         64*8+8,                   v_tmp[0]) #q_id*(64*8+8)
        v_add_u32        (v_tmp[1],         v_tmp[2],                 v_tmp[1]) #h_id*4+p_id*64+q_id*(64*8+8) 

        v_lshlrev_b32    (v_X_lds_rd,         2,                      v_tmp[1]) #cvt to bytes.

    def G_addr_gen():
        """Gate address generation: s_G_buf.base += block.x*SUB_GU*s_GUs + s_eprt_idx*s_eGUs"""
        s_mul_i32       (s_tmp[0],                  s_tg_idx,     SUB_GU)
        s_mul_i32       (s_tmp[0],                  s_tmp[0],     s_GUs)
        s_mul_i32       (s_tmp[1],                  s_eprt_idx,   s_eGUs)
        s_add_u32       (s_tmp[0],                  s_tmp[1],     s_tmp[0])

        s_add_u32       (s_G_buf[0],     s_tmp[0],  s_G_buf[0])
        s_addc_u32      (s_G_buf[1],     0,         s_G_buf[1])

        s_mul_i32       (s_tmp[0],                  s_wave_id,    16)
        s_mul_i32       (s_tmp[0],                  s_tmp[0],     s_GUs)

        v_lshlrev_b32   (v_GU_addr[0],   4,         v[0]) #each thread take 16 bytes
        v_add_u32       (v_GU_addr[0],   s_tmp[0],  v_GU_addr[0])
        s_mul_i32       (s_tmp[0],       64,        s_GUs)

        for i in range(1, CNT_GU_ADDR):
            v_add_u32   (v_GU_addr[i],   s_tmp[0],  v_GU_addr[i-1])


    def U_addr_gen():
        """Up V# address generation: s_U_buf.base = s_G_buf.base + s_GUs * s_hidden_len"""
        assert len(s_U_buf) == len(s_G_buf)
        for Ubuf, Gbuf in zip(s_U_buf, s_G_buf):
            s_mov_b32(Ubuf, Gbuf)

        s_mul_i32       (s_tmp[0],                  s_GUs,        s_hidden_len)
        std.s_add_u64_u32(s_U_buf[:2], s_U_buf[:2], s_tmp[0])

    def D_addr_gen():
        """Down address generation"""
        s_mul_i32        (s_tmp[0],                 s_tg_idx,     SUB_GU*16*Bpp)
        s_mul_i32        (s_tmp[1],                 s_eprt_idx,   s_eDs)
        s_add_u32        (s_tmp[0],                 s_tmp[1],     s_tmp[0])
        std.s_add_u64_u32(s_D_buf[:2],              s_D_buf[:2],  s_tmp[0])

        s_mul_i32       (s_tmp[0],                  s_wave_id,    16)
        s_mul_i32       (s_tmp[0],                  s_tmp[0],     s_Ds)
        v_lshlrev_b32   (v_D_addr[0],    4,         v[0])  #each thread take 16 bytes
        v_add_u32       (v_D_addr[0],    s_tmp[0],  v_D_addr[0])

        s_mul_i32       (s_tmp[0],       64,        s_Ds)
        for i in range(1, SUB_D//64):
            v_add_u32   (v_D_addr[i],   s_tmp[0],   v_D_addr[i-1])

        s_mul_i32       (s_tmp[0],                  s_Ds,         SUB_D)
        s_mov_b32       (s_D_hf_buf_inc,            256*4)
        s_mul_i32       (s_tmp[1],                  s_D_hf_buf_inc,CNT_D_HDIM_BLKS-1)
        s_sub_u32       (s_D_buf_inc,               s_tmp[0],      s_tmp[1])

    def Gate_Up_Down_addr_gen():
        G_addr_gen()
        U_addr_gen() # must follow G_addr_gen, depends on s_G_buf.base
        D_addr_gen()

    def expert_weight_addr_gen():
        s_mul_i32        (s_tmp[0],                   s_tg_idy,     SUB_X)
        s_mul_i32        (s_tmp[0],                   4,            s_tmp[0])
        std.s_add_u64_u32(s_SW_buf[:2],               s_SW_buf[:2], s_tmp[0])
        
        #each row has same data
        v_and_b32       (v_tmp[0],       0xf,          v[0]) #r_id
        v_lshlrev_b32   (v_W_addr[0],    2,            v_tmp[0]) #each thread take 4 bytes
        v_add_u32       (v_W_addr[1],    64,           v_W_addr[0]) #next 16 weights

    def GUQ_addr_gen():
        """"Gate, Up quant address generation"""
        s_lshr_b32      (s_tmp[0],        s_dim_len, 7)     #every 128 one scale
        s_mul_i32       (s_tmp[1],        s_tmp[0],    4)   #into bytes

        EL_PER_COL_POW2: int = 4 if SUB_GU > 256 else 2

        v_and_b32_sdwa       (v_GQ_addr[0],    v[0],                  EL_PER_COL_POW2-1)
        v_mul_i32_i24_sdwa   (v_GQ_addr[0],    v_GQ_addr[0],s_tmp[1])
        v_and_b32_sdwa       (v_tmp[0],        v[0],                  EL_PER_COL_POW2*2 - 1)
        v_lshrrev_b32   (v_tmp[0],        EL_PER_COL_POW2//2,  v_tmp[0]) # this should be log(EL_PER_COL_POW2), but works fine for 2 and 4
        v_mul_i32_i24   (v_tmp[0],        4,                   v_tmp[0])
        v_add_u32       (v_GQ_addr[0],    v_GQ_addr[0],        v_tmp[0])


        s_lshr_b32      (s_tmp[0],        s_hidden_len, 7)             #every 128 one scale
        s_mul_i32       (s_tmp[0],        s_tmp[0],            s_tmp[1])
        v_add_u32_sdwa  (v_UQ_addr[0],    v_GQ_addr[0],        s_tmp[0])

        s_mov_b32       (s_GUQ_buf_inc, (256//128)*4)       #NOTE, reuse s4 s_tg_idz

        s_mul_i32       (s_tmp[0],                  s_tg_idx,            SUB_GU)
        s_lshr_b32      (s_tmp[0],                  s_tmp[0],            7)           # Divide by 128
        s_mul_i32       (s_tmp[0],                  s_tmp[0],            s_tmp[1])
        s_mul_i32       (s_tmp[1],                  s_eprt_idx,          s_eGUQs)
        s_add_u32       (s_tmp[1],                  s_tmp[1],            s_tmp[0])

        std.s_add_u64_u32(s_GQ_buf[:2], s_GQ_buf[:2], s_tmp[1])

    def DQ_addr_gen():
        """"Down quant address generation"""
        s_lshr_b32      (s_tmp[0],        s_hidden_len,        7)           #every 128 one scale
        s_mul_i32       (s_tmp[1],        s_tmp[0],            4)           #into bytes
        s_mul_i32       (s_tmp[0],        s_tg_idx,            SUB_GU)
        s_lshr_b32      (s_tmp[0],        s_tmp[0],            7)           # Divide by 128
        s_mul_i32       (s_tmp[0],        s_tmp[0],            4)

        v_and_b32_sdwa      (v_DQ_addr,       v[0],                0x1)
        v_mul_i32_i24_sdwa  (v_DQ_addr,       v_DQ_addr,           s_tmp[1])
        v_and_b32_sdwa      (v_tmp[0],        v[0],                0x7)
        v_lshrrev_b32       (v_tmp[0],        1,                   v_tmp[0])
        v_mul_i32_i24       (v_tmp[0],        4,                   v_tmp[0])
        v_add_i32           (v_DQ_addr,       v_DQ_addr,           v_tmp[0])   #one line stride
        v_add_i32           (v_DQ_addr,       v_DQ_addr,           s_tmp[0])             #TG offset

        s_mul_i32       (s_tmp[0],            s_eprt_idx,          s_eDQs)

        std.s_add_u64_u32(s_DQ_buf[:2], s_DQ_buf[:2], s_tmp[0])

    def setup_buffer_increments(): # depends on s_tmp1 of DQ_addr_gen
        s_mov_b32       (s_X_buf_inc,   256)
        s_mov_b32       (s_G_buf_inc,   16*256)
        s_mul_i32       (s_DQ_buf_inc,  256//128, s_tmp[1])      #block scale
        s_mov_b32       (s_R_buf_inc,  2*256 if not GEMM2_OPT else 0) # dont advance R when using GEMM2_OPT
        s_mov_b32       (s_U_buf_inc, s_G_buf_inc)

    def setup_GUQ_DQ_buffers():
        GUQ_addr_gen()
        DQ_addr_gen()
        setup_buffer_increments()

    def setup_constants():
        s_mov_b32       (s_perm0,       0x7060302)
        s_mov_b32       (s_perm1,       0x00000400)
        s_mov_b32       (s_perm2,       0x00040100)
        s_mov_b32       (s_perm3,       0x04020100)

        s_mov_b32       (s_log2e,       0x3fb8aa3b)
        s_mov_b32       (s_c1,          0xbd92220c)
        s_mov_b32       (m0,            s_X_lds_wr_base_m0[0])

        v_mov_b32       (v_c2,          0xbfcc4231)
        v_mov_b32       (v_bf16_cvt[1], 0xffff0000)
        v_mov_b32       (v_bf16_cvt[2], 0x7fff0000)
        v_mov_b32       (v_bf16_cvt[3], 0x7fff)

    def XQ_mem_add_gen():
        s_lshr_b32      (s_tmp[0],       s_wave_id,          1)
        s_lshl_b32      (s_XQ_buf_inc,   s_token_cnt,        2)      #FP32
        s_mul_i32       (s_tmp[0],       s_tmp[0],           s_XQ_buf_inc)
        s_add_u32       (s_XQ_buf[0],    s_XQ_buf[0],        s_tmp[0])
        s_addc_u32      (s_XQ_buf[1],    0,                  s_XQ_buf[1])
        s_mov_b32       (s_XQ_buf[2],    s_XQ_buf_inc)       #OOB

        s_lshl_b32      (s_XQ_buf_inc,   s_XQ_buf_inc,       1) #actually increase is 2 cols
        
        s_and_b32       (s_tmp[1],       s_wave_id,          1) #whether wave1 or wave3
        s_cmp_eq_u32    (s_tmp[1],                           1)
        s_cselect_b32   (s_tmp[0],       0,                  1) #1->0; 0->1

        v_mul_i32_i24_sdwa   (v_tmp[0],       v_XQ_addr[0],      s_tmp[0])
        v_mul_i32_i24_sdwa   (v_tmp[1],       v_XQ_addr[1],      s_tmp[1])
        v_add_u32       (v_tmp[0],            v_tmp[0],          v_tmp[1])
        v_mov_b32       (v_XQ_addr[0],        v_tmp[0])

        s_mul_i32       (s_tmp[0],            s_wave_id,          64*4)
        s_sub_u32       (s_tmp[1],            4,                  s_wave_id)
        s_mul_i32       (s_tmp[1],            s_tmp[1],           blk_32x256_size//4)
        s_add_u32       (s_XQ_m0_inc,         s_tmp[0],           s_tmp[1])

    def emit_inst(start: int, count: int, max: int, func: Callable[[int], Any]):
        if start < max:
            inst_cnt: int = count if (start + count) <= max else (max - start)
            for i in range(start, start + inst_cnt):
                func(i)

    def X_mem_load(pf_block: int, start: int, count: int):
        """Dst: LDS! NOTE, X_mem_load MUST be followed by XQ_mem_load, since their M0 are related!!!"""
        def x_ld(i: int):
            buffer_load_dword  (None, v_X_addr[i],  s_X_buf, 0, lds=1, offen=1)
            if i != blk_32x256_mem_ld_insts-1:
                s_add_u32   (m0, (i+1)*256, s_X_lds_wr_base_m0[pf_block])
            else:
                s_add_u32   (m0, s_X_lds_wr_base_m0[pf_block%PF_Bs], s_XQ_m0_inc)

        emit_inst(start=start, count=count, max=blk_32x256_mem_ld_insts, func=x_ld)

    def XQ_mem_load(pf_block:int, start: int, count: int):
        """Dst: LDS!"""
        def xquant_ld(i: int):
            buffer_load_dword (None,  v_XQ_addr[i], s_XQ_buf, 0, lds=1, offen=1)
            if i == xq_blk_32x256_mem_ld_insts-1:
                s_add_u32  (m0, 0, s_X_lds_wr_base_m0[(pf_block+1)%PF_Bs])

        emit_inst(start=start, count=count, max=xq_blk_32x256_mem_ld_insts, func=xquant_ld)

    def GQ_mem_load(start: int = 0, count: int = guq_blk_256xSUB_GU_mem_ld_insts):
        emit_inst(start=start, count=count, max=guq_blk_256xSUB_GU_mem_ld_insts, func=lambda i: buffer_load_dword (v_GQ[i],  v_GQ_addr[i], s_GQ_buf, 0, offen=1))

    def UQ_mem_load(start: int = 0, count: int = guq_blk_256xSUB_GU_mem_ld_insts):
        emit_inst(start=start, count=count, max=guq_blk_256xSUB_GU_mem_ld_insts, func=lambda i: buffer_load_dword (v_UQ[i],  v_UQ_addr[i], s_GQ_buf, 0, offen=1))

    def GU_mem_load(gu: Sequence[AccReg], start: int, count: int, srsrc: Sequence[SReg]):
        def g_ld(i: int):
            addr_idx:int = (i%(CNT_GU_ADDR*2))//2
            off_idx:int  = (i//(CNT_GU_ADDR*2))*2 + i%2
            dst_idx: int = addr_idx*16+off_idx*4
            dst: Sequence[AccReg] = gu[dst_idx:dst_idx+4]
            buffer_load_dwordx4(vdst=dst, vaddr=v_GU_addr[addr_idx], srsrc=srsrc, soffset=0, offen=1, offset12=off_idx*1024) # CDNA3 only has dword LDS passthrough
        
        emit_inst(start=start, count=count, max=GU_256xSUB_GU_mem_ld_insts, func=g_ld)

    def G_mem_load(start: int, count: int):
        GU_mem_load(gu=v_G, start=start, count=count, srsrc=s_G_buf)

    def U_mem_load(start: int, count: int):
        GU_mem_load(gu=v_U, start=start, count=count, srsrc=s_U_buf)

    def D_mem_load(pf_block:int, start: int, count: int):
        """buffer_load_dwordx4"""
        def d_ld(i: int):
            buffer_load_dwordx4(v_D[pf_block][i*4:i*4+4], v_D_addr[i%4], s_D_buf, 0, offen=1)
            if (i%4==3) and (i!=D_SUB_GUx256_mem_ld_insts-1):
                std.s_add_u64_u32(s_D_buf[:2], s_D_buf[:2], s_D_hf_buf_inc)
        emit_inst(start=start, count=count, max=D_SUB_GUx256_mem_ld_insts, func=d_ld)

    def DQ_mem_load(pf_block:int, start: int, count: int):
        """buffer_load_dwordx4"""
        if count > 1: # v_DQ_addr not adapted for indexed use
            assert_length(v_DQ_addr, count)
        emit_inst(start=start, count=count, max=DQ_32x256_mem_ld_insts, func=lambda i:buffer_load_dword (v_DQ[pf_block*sz_vDQ+i], v_DQ_addr, s_DQ_buf, 0, offen=1))

    def X_mem_sa_upd():
        std.s_add_u64_u32(s_X_buf[:2], s_X_buf[:2], s_X_buf_inc)
    def XQ_mem_sa_upd():
        std.s_add_u64_u32(s_XQ_buf[:2], s_XQ_buf[:2], s_XQ_buf_inc)
    def D_mem_sa_upd():
        std.s_add_u64_u32(s_D_buf[:2], s_D_buf[:2], s_D_buf_inc)
    def DQ_mem_sa_upd():
        std.s_add_u64_u32(s_DQ_buf[:2], s_DQ_buf[:2], s_DQ_buf_inc)
    def G_mem_sa_upd():
        std.s_add_u64_u32(s_G_buf[:2], s_G_buf[:2], s_G_buf_inc)
    def U_mem_sa_upd():
        std.s_add_u64_u32(s_U_buf[:2], s_U_buf[:2], s_U_buf_inc)
    def GUQ_mem_sa_upd():
        std.s_add_u64_u32(s_GQ_buf[:2], s_GQ_buf[:2], s_GUQ_buf_inc)
    def R_mem_va_upd():
        std.s_add_u64_u32(s_R_buf[:2], s_R_buf[:2], s_R_buf_inc)

    def R_32x256_lds_wr_addr_gen(): # _v_R_lds_wr
        v_lshrrev_b32    (v_tmp[0],         4,                        v[0])  #h_id
        v_mul_i32_i24    (v_R_lds_wr,       16*2+2,                   v_tmp[0]) #h_id*(16*2+2)

        v_and_b32        (v_tmp[0],         0xf,                      v[0])  #p_id
        v_mul_i32_i24    (v_tmp[1],         2,                        v_tmp[0]) #p_id*2
        v_add_u32        (v_R_lds_wr,       v_tmp[1],                 v_R_lds_wr) #h_id*(16*2+2) + p_id*2

        ###/wave addr offset###
        #wave has offset (16*16/2+8)*wave_idx  in DW
        s_mul_i32        (s_tmp[0],        s_wave_id,         (16*16//2+8))

        v_add_u32        (v_R_lds_wr,        s_tmp[0],        v_R_lds_wr) # add wave offset
        v_lshlrev_b32    (v_R_lds_wr,        2,               v_R_lds_wr)# cvt to bytes

    def R_32x256_lds_rd_addr_gen(): # _v_R_lds_rd
        v_lshrrev_b32    (v_tmp[0],         1,                        v[0])  #h_id
        v_mul_i32_i24    (v_R_lds_rd,       (16*2+2),                 v_tmp[0]) #h_id*(16*2+2)

        v_and_b32        (v_tmp[1],         0x1,                      v[0]) #q_id
        v_add_u32        (v_R_lds_rd,       v_tmp[1],                 v_R_lds_rd) #h_id*(16*2+2) + q_id

        ###/wave addr offset###
        #wave has offset 2*wave_idx  in DW
        s_mul_i32        (s_tmp[0],        s_wave_id,         2)

        v_add_u32        (v_R_lds_rd,        s_tmp[0],        v_R_lds_rd) # add wave offset
        v_lshlrev_b32    (v_R_lds_rd,        2,               v_R_lds_rd) # cvt to bytes

    # X_lds_rd(1-pi, 1-pi, X_lr_idx, 1) 
    # X_lds_rd(0, 0, 0, blk_32x256_lds_rd_insts)
    def X_lds_rd(pf_block:int, start: int, count: int):
        ds_base: int = LDS_X_BASE + (blk_32x256_size+X_Q_lds_size)*pf_block
        def xlds_rd(i: int):
            blk_16x256_idx: int = i//(blk_32x256_lds_rd_insts//2)
            lds_off:int = ((i&3)*16 + blk_16x256_idx*64*4) * 4
            ds_read_b128(vdst=v_X[pf_block][i*4:i*4+4], vaddr=v_X_lds_rd, offset16=ds_base+lds_off)

        emit_inst(start=start, count=count, max=blk_32x256_lds_rd_insts, func=xlds_rd)

    # XQ_lds_rd(1-pi, XQ_lr_idx, 1)
    # XQ_lds_rd(0, 0,   xq_lds_rd_inst) 
    def XQ_lds_rd(pf_block:int, start: int, count: int):
        ds_base: int = LDS_X_BASE + (blk_32x256_size+X_Q_lds_size)*pf_block + blk_32x256_size
        emit_inst(start=start, count=count, max=xq_lds_rd_inst, func=lambda i: ds_read_b32(vdst=v_XQ[pf_block][i], vaddr=v_XQ_lds_rd, offset16=ds_base+i*256))

    # dequantZ(v_z_origin, _v_Z, _v_XQ, _v_GQ, pi, 0, pad)
    # dequantZ(v_z_origin, _v_Z, _v_XQ, _v_GQ, pi, 1, pad)
    # dequantZ(v_gm1_origin, _v_GM1, _v_XQ, _v_UQ, pi, 0, pad)
    # dequantZ(v_gm1_origin, _v_GM1, _v_XQ, _v_UQ, pi, 1, pad)
    def dequantZ(vdst: Sequence[VReg], vsrc: Sequence[VReg], gu_scale: Sequence[VReg], pf_block:int, k:int, pad:int):
        """vdst += vsrc[i] * (v_GQ/v_UQ * v_XQ)"""
        k_offset: int = 4 if SUB_GU > 256 else 2
        X_scale: Sequence[VReg] = v_XQ[pf_block]
        for i in range(CNT_X_Q):  #tokens(M)--2
            vX_off:int = k*CNT_X_Q + i # pi*sz_vXQ + 
            for j in range(CNT_GU_ADDR):  #h-dim(N)--4
                if j==0 or j%2 == pad:
                    vDQ_dpp_idx:int= k*k_offset+(j+pad)//2
                    vGU_off:int = 0 # TODO parametrize
                    # v_tmp[0:1] = v_GQ/v_UQ * v_XQ
                    v_mul_f32_dpp(v_tmp[0], gu_scale[vGU_off], X_scale[vX_off], row_newbcast=vDQ_dpp_idx)
                    v_mov_b32(v_tmp[1], v_tmp[0])
                
                vZ_off:int = (j*2+i)*vs_CD
                for vZ_idx in range(0, vs_CD, 2):
                    idx:int = vZ_off + vZ_idx
                    # vdst=vsrc*v_tmp + vdst
                    v_pk_fma_f32 (vdst=vdst[idx:idx+2], src0=vsrc[idx:idx+2], src1=v_tmp[0:2], src2=vdst[idx:idx+2])

    # dequantR(_v_R, vR_mfma, _v_ZdynQ, _v_DQ, pi, blk/2, blk==(1-pad))
    def dequantR(r_vgpr: Sequence[VReg], r_mfma: Sequence[VReg], r_scale: Sequence[VReg], d_scale: VReg, k: int, no_fma: bool):
        for i in range(32//16):             #tokens(M)--2
            for j in range(256//64):        #dim(N)--4
                vR_idx = (j*2+i)*vs_CD
                dstR = r_vgpr[vR_idx:]
                srcMFMA = r_mfma[vR_idx:]
                if j%2 == 0:
                    vRQ_idx:int = k*2+i
                    vDQ_dpp_idx:int = k*2+j//2
                    v_mul_f32_dpp(v_tmp[0], d_scale, r_scale[vRQ_idx], row_newbcast=vDQ_dpp_idx) 
                    v_mov_b32    (v_tmp[1], v_tmp[0])
                for idx in range(0,vs_CD,2):
                    if no_fma:
                        v_pk_mul_f32   (dstR[idx:idx+2], v_tmp[:2], dstR[idx:idx+2])
                    else:
                        v_pk_fma_f32   (dstR[idx:idx+2], srcMFMA[idx:idx+2], v_tmp[0:2], dstR[idx:idx+2])

    # setup_atomic_exec(_s_atomic_exec, _s_restore_mask, _s_token_idx)
    def setup_atomic_exec():
        if USE_VSKIP:
            s_mov_b32  (s_atomic_exec[0][0], 0)
            for tk_idx in reversed(s_token_idx): # from last to first token, count num of token-idx < s_token_cnt
                s_cmp_lt_u32     (tk_idx,  s_token_cnt)
                s_cselect_b32    (s_tmp[0],               0,                    1)
                s_lshl1_add_u32  (s_atomic_exec[0][0], s_atomic_exec[0][0], s_tmp[0])
        else:
            s_mov_b32 (s_restore_mask[0], 0xffffffff) # activeate all lanes
            s_mov_b32 (s_restore_mask[1], 0xffffffff)
            s_mov_b64 (s_tmp[:2], 0)
    
            for tk_idx, at_exec in zip(s_token_idx, s_atomic_exec): # init s_atomic_exec with 0xffffffffffffffff for all token-index<s_token_cnt
                s_cmp_lt_u32  (tk_idx, s_token_cnt)
                s_cselect_b64 (at_exec, s_restore_mask, s_tmp[:2])

    def R_32x256_mem_atomic(v_src:Sequence[VReg], s_rsrc:Sequence[SReg], v_addr: Sequence[Sequence[VReg]], start:int, count:int):
        def atomic_pk_add(i: int):
            exec_mask = s_atomic_exec[i//2]
            addr = v_addr[i//2][0]
            if USE_VSKIP:
                s_setvskip(s_atomic_exec[0][0], i//2)
            else:
                s_mov_b64 (exec, exec_mask)

            global_atomic_pk_add_bf16 (None, addr, v_src[i], s_rsrc[0:2], offset13s=256 if i&1 else None)

            if USE_VSKIP:
                s_setvskip(0,0)
            else:
                s_mov_b64 (exec, s_restore_mask)

        emit_inst(start=start, count=count, max=R_32x256_mem_atomic_insts,func=atomic_pk_add)

    def R_mem_store(start:int, count:int):
        R_32x256_mem_atomic(v_R_save, s_R_buf, v_R_addr, start, count)

    def blk_cvt(v_dst:Sequence[VReg], v_src: Sequence[VReg], max:int, start:int, count:int):
        inst_cnt: int = count if (start+count <= max) else max - start
        if start < max:
            for i in range(start, start+inst_cnt):
                if RDM == RoundTo.NearestEven:
                    v_cmp_u_f32_e64     (s_bf16_cvt,    v_src[i*2],     v_src[i*2] )# check Nan
                    v_bfe_u32           (v_bf16_cvt[0], v_src[i*2],     16,             1) # Non-Nan case: store lsb of bf16
                    v_add3_u32          (v_bf16_cvt[0], v_src[i*2],     v_bf16_cvt[0],  v_bf16_cvt[3]) # Non-Nan case: add lsb and the increment for rounding
                    v_cndmask_b32_e64   (v_tmp[0],      v_bf16_cvt[0],  v_bf16_cvt[2],  s_bf16_cvt)
                    v_lshrrev_b32       (v_tmp[0],      16,             v_tmp[0]) # convert C to bf16

                    v_cmp_u_f32_e64     (s_bf16_cvt,    v_src[i*2+1],   v_src[i*2+1]) # check Nan
                    v_bfe_u32           (v_bf16_cvt[0], v_src[i*2+1],   16,             1) # Non-Nan case: store lsb of bf16
                    v_add3_u32          (v_bf16_cvt[0], v_src[i*2+1],   v_bf16_cvt[0],  v_bf16_cvt[3]) # Non-Nan case: add lsb and the increment for rounding
                    v_cndmask_b32_e64   (v_tmp[1],      v_bf16_cvt[0],  v_bf16_cvt[2],  s_bf16_cvt)
                    v_and_or_b32        (v_dst[i],      v_tmp[1],       v_bf16_cvt[1],  v_tmp[0])    # pack two bf16 to dword
                if RDM == RoundTo.NearestAway:
                    v_cmp_u_f32_e64     (s_bf16_cvt,    v_src[i*2],     v_src[i*2]) # check Nan
                    v_add3_u32          (v_bf16_cvt[0], v_src[i*2],     v_bf16_cvt[3], 1)
                    v_cndmask_b32_e64   (v_tmp[0],      v_bf16_cvt[0],  v_bf16_cvt[2], s_bf16_cvt)

                    v_cmp_u_f32_e64     (s_bf16_cvt,    v_src[i*2+1],   v_src[i*2+1]) # check Nan
                    v_add3_u32          (v_bf16_cvt[0], v_src[i*2+1],   v_bf16_cvt[3], 1)
                    v_cndmask_b32_e64   (v_tmp[1],      v_bf16_cvt[0],  v_bf16_cvt[2], s_bf16_cvt)

                    v_perm_b32          (v_dst[i],      v_tmp[1],       v_tmp[0],      s_perm0)
                if RDM == RoundTo.Zero:
                    v_perm_b32     (v_dst[i],   v_src[i*2+1], v_src[i*2], s_perm0)

    # dequant R, mul weight, convert
    def R_dqt_mwt_cvt(pi: int):
        for i in range(32//16): #tokens(M)--2
            v_mov_b32  (v_tmp[0], v_W[i])
            v_mov_b32  (v_tmp[1], v_W[i])
            
            for j in range(256//64):#h-dim(N)--4
                r = v_R[pi][(j*2+i)*vs_CD:]
                for k in range(0,vs_CD,2):          #mul_weight
                    v_pk_mul_f32(r[k:k+2], v_tmp[0:2], r[k:k+2])

        blk_cvt(v_dst=v_R[pi], v_src=v_R[pi], max=blk_32x256_cvt_insts, start=0, count=blk_32x256_cvt_insts)

    # core_loop wave, pi = buffer index
    ############################################
    ###### GEMM0: Z     =X*Gate       ##########
    ###### GEMM1: GM1[0]=X*Up         ##########
    ############################################
    def cl_gemm0_gemm1(cl_p:int, pi: int, pad: int): #cl_gemm0_withup(cl_p, pi, pad/2)
        gu_cnt_unit:int = GU_256xSUB_GU_mem_ld_insts//CNT_GU_ADDR
        wait_cnt0:int = CNT_GU_ADDR*gu_cnt_unit - 8 # for K128, every CNT_GU_ADDR can throw 2 dwx4; every dwx4 represents 4 MFMA, so for 32 MFMAs, need 8 dwx4
                                                    # -8, thus 8 dwx4 can sustain 32 MFMAs, enough to throw out X loads(8); XQ loads(4); UQ loads(4)
        s_waitcnt (vmcnt(wait_cnt0) & lgkmcnt(0)) # wait input X lds ready,  2 blks of Gate memload is ready.
        s_barrier()

        K: int = 4 # per half
        NUM_MFMAS: int = CNT_GU_ADDR*CNT_X_Q*K # per half

        def gemm_half(mfmas: int, gemm_dst: Sequence[VReg], dequant_dst: Sequence[VReg], gu: Sequence[AccReg], gu_scale: Sequence[VReg], Krange: Sequence[int], dq_k: int, emit_wait:Callable[[int], None], emit_loads:Callable[[int], None]) -> int:
            """"gemm_dst += G/U * X[pi]"""
            for j in range(CNT_GU_ADDR): # h-dim(N)--4
                for i in range(CNT_X_Q):
                    vZ_idx:int = (j*2+i)*vs_CD
                    vX_off:int = i*sz_vX//CNT_X_Q
                    vG_off:int = j*sz_vGU//CNT_GU_ADDR
                    emit_wait(mfmas)
                    for k in Krange:
                        gk: int = vG_off + k*vs_AB
                        xk: int = vX_off + k*vs_AB
                        v_mfma_f32_16x16x32_fp8_fp8 (vdst=gemm_dst[vZ_idx:vZ_idx+4], vsrc0=gu[gk:gk+2], vsrc1=v_X[pi][xk:xk+2], src2= 0 if k==Krange[0] else gemm_dst[vZ_idx:vZ_idx+4])
                        mfmas+=1
                        emit_loads(mfmas)
            dequantZ(vdst=dequant_dst, vsrc=gemm_dst, gu_scale=gu_scale, pf_block=pi, k=dq_k, pad=pad)
            return mfmas
        
        wait_cnt1:int = CNT_GU_ADDR*gu_cnt_unit - 4 + blk_32x256_mem_ld_insts + xq_blk_32x256_mem_ld_insts + guq_blk_256xSUB_GU_mem_ld_insts
        def wait1(mfmas: int):
            nonlocal wait_cnt1
            if mfmas >= 32 and mfmas%16==0: # when xdl_idx>32, X and XDL_idx/4 U mem load is issued.
                s_waitcnt(vmcnt(wait_cnt1))

        U_ml_idx:int = 0    # U_mem_load
        X_ml_idx:int = 0    # X_mem_load
        XQ_ml_idx:int = 0   # XQ_mem_load
        UQ_ml_idx:int = 0   # UQ_mem_load

        def load_U_X(mfmas: int):
            nonlocal U_ml_idx, X_ml_idx
            if (mfmas+2+cl_p)%4==0: #if (cl_p ^ (XDL_idx&1)) and ((XDL_idx&3) < 2):
                U_mem_load(start=U_ml_idx, count=1) # buffer_load_dwordx4
                U_ml_idx += 1
            if (mfmas+4+cl_p)%4==0: # if (cl_p ^ (XDL_idx&1)) && ((XDL_idx&3) >= 2)
                num_X_loads: int = 2 if SUB_GU < 256 else 1
                X_mem_load(1-pi, X_ml_idx, num_X_loads) #buffer_load_dword LDS
                X_ml_idx += num_X_loads

        def load_U_X_XQ(mfmas: int):
            nonlocal U_ml_idx, X_ml_idx, XQ_ml_idx, UQ_ml_idx
            load_U_X(mfmas=mfmas)
            if mfmas == NUM_MFMAS: # TODO move outside of k-loop
                XQ_mem_load(1-pi, XQ_ml_idx, count=1) #buffer_load_dword
                XQ_ml_idx+=1
                UQ_mem_load(UQ_ml_idx, count=1) #buffer_load_dword
                UQ_ml_idx+=1

        # GEMM0 HALF 1 k=[0..3]:
        # v_GM1[1] = G * X[pi]
        # v_Z = v_GM1[1] * (v_GQ * v_XQ)
        mfmas:int = gemm_half(mfmas=0, gemm_dst=v_GM1[1], dequant_dst=v_Z, gu=v_G, gu_scale=v_GQ, Krange=list(range(K)), dq_k=0, emit_wait=wait1, emit_loads=load_U_X_XQ)
        # GEMM0 HALF 2 k=[4..7]:
        mfmas = gemm_half(mfmas=mfmas, gemm_dst=v_GM1[1], dequant_dst=v_Z, gu=v_G, gu_scale=v_GQ, Krange=list(range(K, K*2)), dq_k=1, emit_wait=wait1, emit_loads=load_U_X)

        s_add_u32       (s_tmp[0],         gemm0_SUB_K,      s_loop_idx)
        s_cmp_lt_u32    (s_tmp[0],         s_loop_cnt)
        s_cselect_b32   (s_GUQ_buf_inc,    s_GUQ_buf_inc,   0)
        GUQ_mem_sa_upd()

        s_waitcnt(vmcnt(wait_cnt0))  #X.blk memload is ready, 8 dwx4 of Up memload is ready. since X/U load was interleaved
        s_barrier()

        wait_cnt2:int = CNT_GU_ADDR*gu_cnt_unit - 4 + guq_blk_256xSUB_GU_mem_ld_insts # actually can be -2, thus every XDL_idx%8 granularity; -4 implicitly means CNG_GU_ADDR is even
        def wait2(mfmas: int):
            nonlocal wait_cnt2
            if mfmas >= 32 and mfmas%16==0:
                s_waitcnt(vmcnt(wait_cnt2))

        lds_prefetch: int = 0
        if SUB_GU > 128:
            lds_prefetch += 16
        if SUB_GU > 192:
            lds_prefetch += 16

        G_ml_idx:int = 0    # G_mem_load
        X_lr_idx:int = 0    # X_lds_rd
        XQ_lr_idx:int = 0   # XQ_lds_rd
        GQ_ml_idx:int = 0   # GQ_mem_load

        def load_G_X_XQ_lds(mfmas: int):
            nonlocal G_ml_idx, X_lr_idx, XQ_lr_idx
            if (mfmas+2+cl_p)%4==0: #if (cl_p ^ (XDL_idx&1)) and ((XDL_idx&3) < 2):
                G_mem_load(start=G_ml_idx, count=1) # buffer_load_dwordx4
                G_ml_idx += 1
            if (mfmas+4+cl_p)%4==0 and mfmas>lds_prefetch: # if (cl_p ^ (XDL_idx&1)) && ((XDL_idx&3) >= 2)
                X_lds_rd(pf_block=1-pi, start=X_lr_idx, count=1) #ds_read_b128
                X_lr_idx += 1
                XQ_lds_rd(pf_block=1-pi, start=XQ_lr_idx, count=1) #ds_read_b32
                XQ_lr_idx += 1

        def load_G_GQ_X_XQ_lds(mfmas: int):
            nonlocal G_ml_idx, GQ_ml_idx, X_lr_idx, XQ_lr_idx
            if (mfmas+4+cl_p)%4==0: # if (cl_p ^ (XDL_idx&1)) && ((XDL_idx&3) >= 2)
                GQ_mem_load(start=GQ_ml_idx, count=1) #buffer_load_dword
                GQ_ml_idx += 1
            load_G_X_XQ_lds(mfmas=mfmas) # make sure G_mem_load->GQ_mem_load->X_lds_rd->XQ_lds_rd order is preserved

        # GEMM1 HALF 1 k=[0..3]:
        # v_GM1[1] = U * X[pi]
        # v_GM1[0] = v_GM1[1] * (v_UQ * v_XQ)
        mfmas = gemm_half(mfmas=0, gemm_dst=v_GM1[1], dequant_dst=v_GM1[0], gu=v_U, gu_scale=v_UQ, Krange=list(range(K)), dq_k=0, emit_wait=wait2, emit_loads=load_G_GQ_X_XQ_lds)
        # GEMM1 HALF 2 k=[4..7]:
        mfmas = gemm_half(mfmas=mfmas, gemm_dst=v_GM1[1], dequant_dst=v_GM1[0], gu=v_U, gu_scale=v_UQ, Krange=list(range(K, K*2)), dq_k=1, emit_wait=wait2, emit_loads=load_G_X_XQ_lds)

        # zero buffer increments when done looping
        s_add_u32       (s_tmp[0],         gemm0_SUB_K*2,  s_loop_idx)
        s_cmp_lt_u32    (s_tmp[0],         s_loop_cnt)
        s_cselect_b32   (s_X_buf_inc,      s_X_buf_inc,    0)
        s_cselect_b32   (s_XQ_buf_inc,     s_XQ_buf_inc,   0)

        s_add_u32       (s_tmp[0],         gemm0_SUB_K*2,  s_loop_idx)
        s_cmp_lt_u32    (s_tmp[0],         s_loop_cnt)
        s_cselect_b32   (s_G_buf_inc,      s_G_buf_inc,    0)

        X_mem_sa_upd()
        XQ_mem_sa_upd()
        G_mem_sa_upd()
        U_mem_sa_upd()

    ############################################
    ###### GEMM2: R=Z*Down            ##########
    ############################################
    def cl_gemm2(cl_p:int, pi: int, pad: int): #cl_gemm2(cl_p, pi, pad/2)
        vm_cnt_unit:int = D_SUB_GUx256_mem_ld_insts//CNT_D_HDIM_BLKS
        Z_cnt_unit:int  = sz_vZ//2//CNT_D_HDIM_BLKS
        D_cnt_unit:int  = sz_vD//CNT_D_HDIM_BLKS//4

        wait_cnt0:int = vm_cnt_unit*(CNT_D_HDIM_BLKS-1) + DQ_32x256_mem_ld_insts + (R_32x256_mem_atomic_insts if not USE_VSKIP else 0)
        wait_cnt1:int = vm_cnt_unit*(CNT_D_HDIM_BLKS-1) +  (R_32x256_mem_atomic_insts if not USE_VSKIP else 0)

        # wait 1 blk of D memload and DQ are ready.
        if GEMM2_OPT:
            s_waitcnt (vmcnt(wait_cnt1) & lgkmcnt(0)) # & LDS
        else:
            s_waitcnt (vmcnt(wait_cnt1))

        s_barrier()

        mfmas:int = 0
        D_ml_idx:int = 0
        DQ_ml_idx:int = 0
        R_lr_idx:int = 0
        R_lw_idx:int = 0

        for blk in range(CNT_D_HDIM_BLKS):
            dstR: Sequence[VReg]
            if blk>=2-pad:
                dstR = v_GMAX # reuse GMAX
            else:
                dstR = v_R[pi]

            for j in range(256//64): #dim(N)--4
                vD_off:int = blk*4*D_cnt_unit + j*D_cnt_unit
                srcD: Sequence[AccReg] = v_D[pi][vD_off:]
                for i in range(32//16): # tokens(M)--2
                    vR_idx:int = (j*2+i)*vs_CD
                    vZ_off:int = i*sz_vZ//2 + blk*Z_cnt_unit
                    srcZ: Sequence[VReg] = v_Z[vZ_off:]

                    if mfmas>0 and (mfmas%16)==0:
                        s_waitcnt(vmcnt(wait_cnt0))

                    for k in range(64//32): # dim(K)--2
                        v_mfma_f32_16x16x32_fp8_fp8(dstR[vR_idx:vR_idx+4], srcD[k*vs_AB:k*vs_AB+2], srcZ[k*vs_AB:k*vs_AB+2], 0 if k==0 and (blk==0 or blk%2==pad) else dstR[vR_idx:vR_idx+4])
                        mfmas+=1

                        if (mfmas+2+cl_p)%4==0:
                            D_mem_load(pf_block=1-pi, start=D_ml_idx, count=1) #buffer_load_dwordx4
                            D_ml_idx += 1
                        
                        if GEMM2_OPT:
                            if (mfmas+1+cl_p)%2==0:
                                R_reshape_rd(pf_block=pi,start=R_lr_idx, count=2) # ds_read_b32 * 2
                                R_lr_idx+=2

                                r_load_multiplier:int = 1 if SUB_GU <= 128 else 2
                                if mfmas > 16*r_load_multiplier:
                                    R_reshape_wr(pf_block=1-pi, start=R_lw_idx, count=1) # ds_write_b64
                                    R_lw_idx += 1

                        if (mfmas+4+cl_p)%4==0:
                            DQ_mem_load(pf_block=1-pi, start=DQ_ml_idx, count=1) #buffer_load_dword
                            DQ_ml_idx += 1

            if (blk%2==1-pad) or (blk==CNT_D_HDIM_BLKS-1):
                dequantR(r_vgpr=v_R[pi], r_mfma=dstR, r_scale=v_ZdynQ, d_scale=v_DQ[pi], k=blk//2, no_fma=blk==(1-pad))

        s_add_u32       (s_tmp[0],       gemm2_SUB_N*2,    s_loop_idx)
        s_cmp_lt_u32    (s_tmp[0],       s_loop_cnt)
        s_cselect_b32   (s_D_buf_inc,    s_D_buf_inc,     0)
        s_cselect_b32   (s_D_hf_buf_inc, s_D_hf_buf_inc,  0)
        s_cselect_b32   (s_DQ_buf_inc,   s_DQ_buf_inc,    0)

        D_mem_sa_upd()
        DQ_mem_sa_upd()

        R_dqt_mwt_cvt(pi)

        if GEMM2_OPT:
            s_cmp_ge_u32    (s_loop_idx,     gemm2_SUB_N*2)
            s_cselect_b32   (s_R_buf_inc,    512,         s_R_buf_inc)
        else:
            R_reshape_wr(pi, 0, R_32x256_lds_wr_insts)
            s_waitcnt(lgkmcnt(0)) #reshape wr ready
            s_barrier()

            R_reshape_rd(0, 0, R_32x256_lds_rd_insts)
            s_waitcnt(lgkmcnt(0))

        R_mem_store(0, R_32x256_mem_atomic_insts)
        R_mem_va_upd()

    # Z = SILU/GELU(Z) * GM1[0]
    def G_actv_D_load():
        D_ml_idx: int = 0 # D_mem_load 
        gu_cnt_unit:int = GU_256xSUB_GU_mem_ld_insts//CNT_GU_ADDR
        wait_cnt0:int = (CNT_GU_ADDR-1)*gu_cnt_unit
        assert len(v_tmp) >= vs_CD

        for j in range(CNT_GU_ADDR): # SUB_GU//CNT_TG_STRIDE(16*CNT_WV) = 256/64=4
            for i in range(CNT_X_Q): # SUB_X//16 = 32/16=2
                vZ_idx:int = (j*2+i)*vs_CD # vs_CD=4
                if D_ml_idx%gu_cnt_unit==0:
                    s_waitcnt(vmcnt(wait_cnt0)) #wait one blk G load done (should be D?)

                D_mem_load(pf_block=0, start=D_ml_idx, count=1) # buffer_load_dwordx4
                D_ml_idx+=1
                
                if ACTIVATION == Activation.Gelu:
                    for k in range(vs_CD): # x * x
                        v_mul_f32(v_tmp[k], v_Z[vZ_idx+k], v_Z[vZ_idx+k])
                    for k in range(vs_CD): # c1*x*x+c2
                        v_fma_f32(v_tmp[k], v_tmp[k], s_c1, v_c2)
                    for k in range(vs_CD): # x*(c1*x*x+c2)
                        v_mul_f32(v_tmp[k], v_tmp[k], v_Z[vZ_idx+k])
                    for k in range(vs_CD): # log2e * (x*(c1*x*x+c2))
                        v_mul_f32_e64(v_tmp[k], v_tmp[k], s_log2e)
                    for k in range(vs_CD): # emu = e^(x*(c1*x*x+c2))
                        v_exp_f32(v_tmp[k], v_tmp[k])
                elif ACTIVATION == Activation.Silu: # SILU
                    for k in range(vs_CD): # log2e * (-x)
                        v_mul_f32_e64(v_tmp[k], neg(v_Z[vZ_idx+k]), s_log2e) # TODO neg(v_Z[vZ_idx+k])
                    for k in range(vs_CD): # emu = e^(-x)
                        v_exp_f32(v_tmp[k], v_tmp[k])

                D_mem_load(pf_block=0, start=D_ml_idx, count=1) # buffer_load_dwordx4
                D_ml_idx+=1

                for k in range(vs_CD): # 1.0 + emu
                    v_add_f32_sdwa(v_tmp[k], v_tmp[k], FConst(1.0))
                for k in range(vs_CD): # 1/(1.0 + emu)
                    v_rcp_f32(v_tmp[k], v_tmp[k])
                for k in range(vs_CD): # x * 1/(1.0 + emu)
                    v_mul_f32(v_Z[vZ_idx+k], v_Z[vZ_idx+k], v_tmp[k])

                for k in range(vs_CD): #v_Z = GEMM0(v_Z) * GEMM1(v_GM1[0])
                    v_mul_f32  (v_Z[vZ_idx+k], v_Z[vZ_idx+k], v_GM1[0][vZ_idx+k])

    def G_max_lds_wr(k_grp: int):   
        qnt_idx: int = k_grp*2 #write two max vpgr
        v_lshlrev_b32    (v_tmp[0],      3,             v[0]) #2DW per thread
        s_mul_i32        (s_tmp[0],      512,           s_wave_id)
        v_add_u32        (v_tmp[0],      s_tmp[0],      v_tmp[0])
        ds_write_b64     (v_tmp[0],      v_Max[qnt_idx:qnt_idx+2],offset16=LDS_GMAX_BASE)

    def G_max_lds_rd():
        v_and_b32        (v_tmp[0],      0xf,         v[0])
        v_lshlrev_b32    (v_tmp[0],      3,           v_tmp[0]) #2DW per thread

        for i in range(16):
            ds_read_b64  (v_GMAX[i*2:i*2+2], v_tmp[0], offset16= LDS_GMAX_BASE + 8*16*i)

    def G_reshape_wr():
        v_lshrrev_b32    (v_tmp[0],         5,                        v[0]) #h_id
        v_lshlrev_b32    (v_tmp[1],         5,                        v_tmp[0]) #h_id*32

        v_and_b32        (v_tmp[0],         0x1f,                     v[0]) #r_id
        v_lshrrev_b32    (v_tmp[2],         4,                        v_tmp[0]) #p_id
        v_add_u32        (v_tmp[1],         v_tmp[2],                 v_tmp[1]) #h_id*32+p_id

        v_and_b32        (v_tmp[0],         0xf,                      v[0]) #q_id
        v_lshlrev_b32    (v_tmp[0],         1,                        v_tmp[0]) #q_id*2
        v_add_u32        (v_tmp[1],         v_tmp[0],                 v_tmp[1]) #h_id*32+p_id+q_id*2

        v_lshlrev_b32    (v_tmp[0],         2,                        v_tmp[1]) #cvt to bytes.

        s_mul_i32        (s_tmp[0],         256,                      s_wave_id )
        v_add_u32_e64    (v_tmp[0],         v_tmp[0],                 s_tmp[0])

        for k in range(len(v_Z)//4):
            lds_off:int = (CNT_WV*CNT_GU_ADDR*64*(k&1) + CNT_WV*64*(k//2)) * 4
            ds_write_b32 (v_tmp[0],         v_Z[k],                   offset16=LDS_G_RSP_BASE + lds_off)

    def G_reshape_rd():
        v_lshrrev_b32    (v_tmp[0],         4,                        v[0]) #h_id
        v_lshlrev_b32    (v_tmp[1],         6,                        v_tmp[0]) #h_id*64

        v_and_b32        (v_tmp[0],         0xf,                      v[0]) #q_id
        v_lshlrev_b32    (v_tmp[0],         1,                        v_tmp[0]) #q_id*2
        v_add_u32        (v_tmp[1],         v_tmp[0],                 v_tmp[1]) #h_id*64+p_id+q_id*2

        v_lshlrev_b32    (v_tmp[0],         2,                        v_tmp[1]) #cvt to bytes.

        for k in range(0, len(v_Z), 2):
            lds_off:int = ((((k&3)//2)*32) + (k//4)*256) * 4
            ds_read_b64  (v_Z[k:k+2],       v_tmp[0],                 offset16=LDS_G_RSP_BASE + lds_off)

    def G_dyn_quant(k_grp: int, quant_count: int):
        qnt_idx:int = k_grp*2
        vMaxAtIdx = v_Max[qnt_idx:]
        v_mov_b32  (vMaxAtIdx[0],   0x358637bd) # 0.000001 or 1e-6
        v_mov_b32  (vMaxAtIdx[1],   0x358637bd)

        for j in range(qnt_idx, qnt_idx+quant_count):
            for i in range(CNT_X_Q):
                vZ_idx: int = (j*CNT_X_Q+i)*vs_CD
                z=v_Z[vZ_idx:]
                for k in range(0, vs_CD, 2):
                    v_max3_f32  (vMaxAtIdx[i], abs(z[k]), abs(z[k+1]), vMaxAtIdx[i])

        G_max_lds_wr(k_grp)
        s_waitcnt(lgkmcnt(0))
        s_barrier()

        G_max_lds_rd()
        s_waitcnt(lgkmcnt(0))

        for i in range(0,16,2):
            v_max3_f32(vMaxAtIdx[0], abs(v_GMAX[i*2]),   abs(v_GMAX[(i+1)*2]),   vMaxAtIdx[0])
            v_max3_f32(vMaxAtIdx[1], abs(v_GMAX[i*2+1]), abs(v_GMAX[(i+1)*2+1]), vMaxAtIdx[1])

        v_rcp_f32(vMaxAtIdx[0], vMaxAtIdx[0])
        v_rcp_f32(vMaxAtIdx[1], vMaxAtIdx[1])

        v_mov_b32(v_tmp[0], DENO_FP8)

        v_mul_f32(vMaxAtIdx[0], v_tmp[0], vMaxAtIdx[0])
        v_mul_f32(vMaxAtIdx[1], v_tmp[0], vMaxAtIdx[1])

        for j in range(qnt_idx, qnt_idx+quant_count):
            vZ_cvt = v_Z[j * CNT_X_Q:]
            for i in range(CNT_X_Q):
                vZ_idx: int = (j*CNT_X_Q+i)*vs_CD
                z=v_Z[vZ_idx:]

                for k in range(vs_CD):
                    v_mul_f32(z[k],  vMaxAtIdx[i], z[k])

                v_cvt_pk_fp8_f32 (vZ_cvt[i], z[0], z[1], op_sel=[0,0,0])
                v_cvt_pk_fp8_f32 (vZ_cvt[i], z[2], z[3], op_sel=[0,0,1])

        v_rcp_f32 (v_ZdynQ[qnt_idx],   vMaxAtIdx[0])
        v_rcp_f32 (v_ZdynQ[qnt_idx+1], vMaxAtIdx[1])

    def cl_actv_reshape_D_load():
        G_actv_D_load()
        R_32x256_mem_store_addr_gen()
        DQ_mem_load(pf_block=0, start=0, count=DQ_32x256_mem_ld_insts)
        for k in range(CNT_GU_ADDR//2):
            G_dyn_quant(k, quant_count=2)
        if CNT_GU_ADDR % 2 != 0:
            G_dyn_quant(CNT_GU_ADDR//2, quant_count=1)

        G_reshape_wr()
        s_waitcnt (lgkmcnt(0))
        s_barrier()
        G_reshape_rd()

    def R_32x256_lds_wr(ds_base: int, vdata: Sequence[VReg], vaddr: VReg, start: int, count: int):
        """ds_write_b64"""
        def r_lds_wr(i: int):
            lds_off: int = ((i//2)+(i&1)*4)*(16*32 + 32) * 4
            ds_write_b64 (vaddr, vdata[i*2:i*2+2], offset16=ds_base + lds_off)
        emit_inst(start=start, count=count, max=R_32x256_lds_wr_insts, func=r_lds_wr)

    def R_reshape_wr(pf_block:int, start:int, count:int):
        """ds_write_b64"""
        if GEMM2_OPT:
            R_32x256_lds_wr(LDS_R_BASE+pf_block*LDS_R_BLK_SIZE, v_R[pf_block], v_R_lds_wr, start, count)
        else:
            R_32x256_lds_wr(LDS_R_BASE, v_R[pf_block], v_R_lds_wr, start, count)

    def R_32x256_lds_rd(ds_base: int, vdata: Sequence[VReg], vaddr: VReg, start: int, count: int):
        """ds_read_b32"""
        def r_lds_wr(i: int):
            v8_off:int = (16*32 + 32)*4*(i//8)
            v8_idx:int = i&7
            lds_off:int = (v8_off + (v8_idx//2)*4*2 + (v8_idx&1)*(16*2+2)*32) * 4
            ds_read_b32 (vdata[i], vaddr, offset16=ds_base + lds_off)
        emit_inst(start=start, count=count, max=R_32x256_lds_rd_insts, func=r_lds_wr)

    def R_reshape_rd(pf_block:int, start:int, count:int):
        """ds_read_b32"""
        if GEMM2_OPT:
            R_32x256_lds_rd(LDS_R_BASE+pf_block*LDS_R_BLK_SIZE, v_R_save, v_R_lds_rd, start, count)
        else:
            R_32x256_lds_rd(LDS_R_BASE, v_R_save, v_R_lds_rd, start, count)

    def core_loop(cl_p: int, pad: int):
        gemm0_loop = label(label_gemm0[cl_p+pad])
        for pi in range(2):
            cl_gemm0_gemm1(cl_p, pi, pad//2)
            
            s_addk_i32        (s_loop_idx,    gemm0_SUB_K)
            s_cmp_lt_i32      (s_loop_idx,    s_loop_cnt)
            s_cbranch_scc0    (label_actv[cl_p+pad])
        s_branch(gemm0_loop)

        label(label_actv[cl_p+pad])
        setup_atomic_exec() #can only be called after gemm01 since it resuses X_buf / G_buf srsrc
        cl_actv_reshape_D_load()
        D_mem_sa_upd()
        DQ_mem_sa_upd()

        if GEMM2_OPT:
            s_waitcnt (lgkmcnt(0))
            s_barrier()
            for r1, r2 in zip(v_R[0][:R_32x256_lds_wr_insts*2], v_R[1][:R_32x256_lds_wr_insts*2]): # original kernel uses _v_R_save_reg_size, typo?
                v_mov_b32(r1, 0)
                v_mov_b32(r2, 0)
            R_reshape_wr(pf_block=0, start=0, count=R_32x256_lds_wr_insts)

        s_mov_b32  (s_loop_idx, 0)
        s_waitcnt(vmcnt(0) & expcnt(0) & lgkmcnt(0)) # wait Z,D,DQ is ready

        gemm2_loop = label(label_gemm2[cl_p+pad])
        for pi in range(2):
            cl_gemm2(cl_p, pi, pad//2)
            s_addk_i32        (s_loop_idx,    gemm2_SUB_N)
            s_cmp_lt_i32      (s_loop_idx,    s_loop_cnt)
            s_cbranch_scc0    (label_aligned_exit)
        s_branch(gemm2_loop)
    ######################################## FMOE ENTRY ########################################
    s_and_b32(           s[1],       s[1],     0xffff)            # address is 48bits, so mask not-used bits 

    load_args()
    extract_thread_block_ids()
    setup_mubuf_srsrc()

    s_mul_i32(       s_tmp[0],    s_tg_idy,     SUB_X)
    s_cmp_lt_i32(    s_tmp[0],    s_Xc_buf[0])
    s_cbranch_scc0(  code_exit)

    s_mov_b32(s_loop_idx, 0)
    s_mov_b32(s_loop_cnt, s_dim_len)

    expert_idx_s_load()

    token_idx_xaddr_load()

    R_32x256_mem_store_addr_gen()

    X_lds_m0_write_addr_gen()

    blk_32x256k_lds_rd_addr_gen()

    Gate_Up_Down_addr_gen()

    expert_weight_addr_gen()

    setup_GUQ_DQ_buffers()

    setup_constants()

    s_waitcnt(vmcnt(0) & expcnt(0) & lgkmcnt(0)) # v_XQ_addr ready token_idx_xaddr_load()

    v_and_b32        (v_XQ_addr[0],       0x00ffffff,         v_XQ_addr[0])
    v_and_b32        (v_XQ_addr[1],       0x00ffffff,         v_XQ_addr[1])
    v_lshlrev_b32    (v_XQ_addr[0],       2,                  v_XQ_addr[0])
    v_lshlrev_b32    (v_XQ_addr[1],       2,                  v_XQ_addr[1])

    XQ_mem_add_gen()
    v_lshlrev_b32    (v_XQ_lds_rd,   2,     v[0]) # XQ_lds_rd_addr_gen(_v_XQ_lds_rd)

    GQ_mem_load()

    #Weight load 
    buffer_load_dword  (v_W[0], v_W_addr[0], s_SW_buf, 0, offen=1)
    buffer_load_dword  (v_W[1], v_W_addr[1], s_SW_buf, 0, offen=1)

    X_mem_load(pf_block=0, start=0, count=blk_32x256_mem_ld_insts)
    XQ_mem_load(pf_block=0, start=0, count=xq_blk_32x256_mem_ld_insts)
    X_mem_sa_upd() # buffer inc
    XQ_mem_sa_upd()

    G_mem_load(start=0, count=GU_256xSUB_GU_mem_ld_insts) # vmcnt = blk_32x256_mem_ld_insts + xq_blk_32x256_mem_ld_insts + GU_256xSUB_GU_mem_ld_insts
    G_mem_sa_upd()

    for z in v_Z:
        v_mov_b32(z, 0)

    for gm in [*v_GM1[0], *v_GM1[1]]:
        v_mov_b32(gm, 0)

    R_32x256_lds_wr_addr_gen()
    R_32x256_lds_rd_addr_gen()

    s_waitcnt(vmcnt(GU_256xSUB_GU_mem_ld_insts)) # wait for x.block[1] ready blk_32x256_mem_ld_insts + xq_blk_32x256_mem_ld_insts
    s_barrier()

    X_lds_rd(pf_block=0, start=0, count=blk_32x256_lds_rd_insts)
    XQ_lds_rd(pf_block=0, start=0, count=xq_lds_rd_inst)

    if SUB_GU == 320:
        s_and_b32 (s_tmp[0], s_tg_idx, 0x1)
        s_cmp_eq_u32(s_tmp[0], 0)    # even
        s_cbranch_scc0(label_tg_odd) # Branch if odd

    s_cmp_lt_i32(s_wave_id, 2)
    s_cbranch_scc0(label_gemm0[1]) # wave23 -> core_loop(1, 0)

    core_loop(0, 0) ########### wave01 label_gemm0[0] ###########

    label(label_aligned_exit)
    s_nop(0)
    s_nop(0)
    s_branch(label_main_loops_exit)

    core_loop(1, 0) ########### wave23 label_gemm0[1] ###########

    if SUB_GU == 320:
        label(label_tg_odd)
        s_cmp_lt_i32(s_wave_id, 2)
        s_cbranch_scc0 (label_gemm0[3])

        core_loop(0, 2) ########### wave01 label_gemm0[2] ########### this exits to label_aligned_exit
        core_loop(1, 2) ########### wave01 label_gemm0[3] ###########

    label(label_main_loops_exit)

    if GEMM2_OPT:
        s_cmp_ge_u32    (s_R_buf_inc,    0)           #dim is small, like 512, can cause this happen
        s_cselect_b32   (s_R_buf_inc,    512,        s_R_buf_inc)

        s_waitcnt(lgkmcnt(0)) #reshape wr ready
        s_barrier()
        s_cmp_eq_u32    (s_dim_len, 256)
        s_cbranch_scc0  (label_nonedim256)

        # special handling for dim256
        R_reshape_wr(0, 0, R_32x256_lds_wr_insts)
        s_waitcnt(lgkmcnt(0)) #reshape wr ready
        s_barrier()
        R_reshape_rd(0, 0, R_32x256_lds_rd_insts)
        s_waitcnt(lgkmcnt(0))#reshape wr ready
        R_mem_store(0, R_32x256_mem_atomic_insts)
        s_branch (code_exit)

        label(label_nonedim256)

        R_reshape_rd(0, 0, R_32x256_lds_rd_insts)
        s_waitcnt (lgkmcnt(0)) #reshape rd ready
        R_mem_store(0, R_32x256_mem_atomic_insts)
        R_mem_va_upd()
        R_reshape_wr(1, 0, R_32x256_lds_wr_insts)
        s_waitcnt (lgkmcnt(0) )#reshape wr ready
        s_barrier()
        R_reshape_rd(1,0, R_32x256_lds_rd_insts)
        s_waitcnt (lgkmcnt(0)) #reshape rd ready
        R_mem_store(0, R_32x256_mem_atomic_insts)

    label(code_exit)
    s_waitcnt(vmcnt(0) & expcnt(0) & lgkmcnt(0)) # unnecessary, engpgm implies wait
    s_endpgm()

    ######################################## FMOE EXIT ########################################

def fmoe_entrypoint(sub_gu: int, activation: Activation = Activation.Silu, use_vskip: bool = False) -> str:
    return f"fmoe_bf16_blockscaleFp8_g1u1_{"vs" if use_vskip else "novs"}_{activation.name.lower()}_1tg_32x{sub_gu}_64a"

def aiter_cxx_abi_func_name(kernel_entry_point: str) -> str:
    return f"_ZN5aiter{len(kernel_entry_point)}{kernel_entry_point}E"

def generate_aiter_fmoe_variant(sub_gu: int, activation: Activation = Activation.Silu, use_vskip: bool = False, gemm2_opt: bool = True, file: KernelFile | None = None) -> KernelFile:
    entrypoint: str = fmoe_entrypoint(sub_gu=sub_gu, activation=activation, use_vskip=use_vskip)
    return fmoe_variant(file=file, func_name=aiter_cxx_abi_func_name(entrypoint), sub_gu=sub_gu, rdm=RoundTo.NearestAway, activation=activation, use_vskip=use_vskip, gemm2_opt=gemm2_opt)

def generate_aiter_fmoe_variants_multi_file() -> dict[Tuple[int, Activation, bool], KernelFile]:
    variants: dict[Tuple[int, Activation, bool], KernelFile] = dict()
    for sub_gu in [128, 192, 256, 320, 512]:
        for activiation in [Activation.Silu, Activation.Gelu]:
            for vskip in [False, True]:
                variants[(sub_gu, activiation, vskip)]= generate_aiter_fmoe_variant(sub_gu=sub_gu, activation=activiation, gemm2_opt=True, use_vskip=vskip)
    return variants
