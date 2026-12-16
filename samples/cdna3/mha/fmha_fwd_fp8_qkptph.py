# Copyright Advanced Micro Devices, Inc.
# SPDX-License-Identifier: MIT

"""Reverse engineered generator of the aiter gfx942 (MI308) FP8 hd128 causal batch-prefill MHA kernel with a paged KV
cache (aiter PR #3757, "qkptph": Q packed by cu_seqlens_q, K and V paged, per-token K descale, per-head V descale).

    O = softmax(scale * Q @ K^T, causal) @ V        Q, K, V fp8, O bf16

This module regenerates the code object of PR 3757
    hsa/gfx942/fmha_v3_fwd/MI308/fmha_fwd_hd128_fp8_causal_qkptph_vph_ps.co      (page size 16, the PR head 09542e4c5)
byte for byte (.text and kernel descriptor). The other three code objects of the PR (ps64, qt128, qt64) are not covered.
The PR was not merged, its code objects are in the aiter ref refs/prsrc/3757. README.md describes how this generator was
recovered and how to verify it.

Structure of the kernel (8 waves, 512 threads, 64 KiB LDS, 256 VGPRs, no AccVGPRs). A work-group processes query tiles
of 256 rows of one (batch, head), persistent, in snake order:

    prologue            arguments, lane layouts, p_scale, pages / KV length / query rows of the batch, descriptors
    tile_start          per query tile: causal key limit, accumulators, q descale, first page indices
    path A (waves 0-3)  load Q, stream K tiles (128 keys) into LDS with global_load_lds, double buffered
    path B (waves 4-7)  load Q, stream V tiles into LDS with global_load_dwordx4 + ds_write2, double buffered
    loops               every wave: S = K @ Q^T (MFMA 32x32x16 fp8) for its 32 rows, K descale per token, online
                        softmax, P -> fp8, O += P @ V. Unmasked tiles first (fast bit-trick exp2), then the tiles on
                        the causal diagonal (mask, exact exp2). Ping and pong use the two LDS buffers.
    epilogue            O / row sum * V descale -> bf16 -> O, next query tile
"""

from dataclasses import dataclass
from enum import Enum
from functools import partial

from superasm.function import Function
from superasm.gen.cdna3_isa import CDNA3, SGprWorkGroupID, VGprWorkItemID, expcnt, kernel, lgkmcnt, vmcnt
from superasm.gen.cdna3_regs import m0, vcc
from superasm.kernel import KernelFile
from superasm.operands import OFF
from superasm.regs import SRegFile, VRegFile, neg, sregs, vregs

from .aiter_abi import add_mha_args, set_mha_kernel_descriptor


class Variant(Enum):
    """The four code objects of PR 3757: (file suffix, symbol suffix). generate supports PS"""
    PS = ("ps", "")                                             # page size 16, 256 query rows per work-group
    PS64 = ("ps64", "_ps64")                                    # page size 64
    QT128 = ("qt128", "_qt128")                                 # 128 query rows
    QT64 = ("qt64_4w_16x16_kv64_1buf", "_qt64_4w_16x16_kv64_1buf") # 64 query rows, 4 waves, MFMA 16x16, 64 keys/tile


@dataclass(frozen=True)
class MhaConfig:
    variant: Variant = Variant.PS

    def entrypoint(self) -> str:
        name: str = "fmha_fwd_hd128_fp8_causal_qkptph_vph" + self.variant.value[1]
        return f"_ZN5aiter{len(name)}{name}E"

    def co_name(self) -> str:
        return f"fmha_fwd_hd128_fp8_causal_qkptph_vph_{self.variant.value[0]}.co"

    def aiter_path(self) -> str:
        return "hsa/gfx942/fmha_v3_fwd/MI308/" + self.co_name()


# scalar registers
S_KARG = 0          # s[0:1] kernel argument pointer
S_TG_X, S_TG_Y, S_TG_Z = 2, 3, 4
S_O = 4             # s[4:7] buffer descriptor of O
S_Q = 8             # s[8:11] Q
S_K = 12            # s[12:15] K
S_V = 16            # s[16:19] V
S_Q_DESCALE = 20    # s[20:21]
S_K_DESCALE = 22    # s[22:23]
S_V_DESCALE = 24    # s[24:25]
S_SCALE_LOG2E = 26  # s26, s27: scale * log2(e)
S_SCALE = 28
S_Q_LEN = 29        # query rows of the batch
S_Q_TS = 30
S_Q_HS = 31
S_Q_BS = 32
S_V_SCALE = 35      # per-head V descale
S_Q_SEQS = 36
S_O_SEQS = 37
S_K_SEQS = 38
S_V_SEQS = 39
S_GQA = 58          # query heads per KV head, then its log2
S_KV_LEN = 59
S_WAVE = 62
S_TILE = 63         # query tile, from the work-group id
S_HEAD = 64
S_BATCH = 65
S_T0, S_T1 = 66, 67 # temporaries
S_PAGES = 76        # s[76:79] buffer descriptor of the page indices of the batch
S_INDPTR = 74       # s[74:75] kv_indptr
S_K_PAGE_STRIDE = 80
S_V_PAGE_STRIDE = 81
S_Q_START = 82      # first row of the batch in packed Q, then the persistent iteration
S_ITER = 82
S_SCHED_GROUPS = 83
S_TOTAL_PAGES = 86
S_DESC_K_HEAD_STRIDE = 87
S_DESC_Q_BS, S_DESC_Q_HS, S_DESC_K_BS, S_DESC_K_HS, S_DESC_V_BS, S_DESC_V_HS = 88, 89, 90, 91, 92, 93
S_P_SCALE_LOG = 94
S_LAST_TILE = 56
S_QT = 57           # query tile the work-group processes
S_KV_END = 43      # causal key limit of the tile
S_ROW0 = 50         # first query row of the tile
S_KV = 68           # first key of the current KV tile
S_KV_FULL = 69     # keys below need no causal mask
S_SEQLENS_KV = 96   # s[96:97]
S_CU_SEQLENS_Q = 98 # s[98:99]

# vector registers
V_O = 116           # v[116:179] O accumulators
V_MAX = 192         # row max
V_Q_DESCALE = 247
V_Q = 4             # v[4:19] Q fragment of the wave
V_K = 20            # v[20:35] K (then V) fragments read from LDS
V_S = 52            # v[52:115] S (P) of 32 rows x 128 keys
V_KV_LIMIT = 194
V_K_PAGE = 248      # v248..v251 page indices, then K descales

V_PAGES: tuple[tuple[int, ...], ...] = ((181, 182, 244, 245), (246, 210, 211, 212))

# (register, kernel argument offset) in the order the kernel loads them
SCALAR_ARGS_X2: tuple[tuple[int, int], ...] = ((S_O, 0x0), (S_Q, 0x10), (S_K, 0x20), (S_V, 0x30))
SCALAR_ARGS: tuple[tuple[int, int], ...] = (
    (S_SCALE, 0x50), (S_Q_LEN, 0x60), (S_Q_SEQS, 0x70), (S_Q_TS, 0x80), (S_Q_HS, 0x90), (S_Q_BS, 0xa0), (S_GQA, 0xb0),
    (S_KV_LEN, 0x110), (S_K_SEQS, 0xc0), (52, 0xd0), (53, 0xe0), (S_V_SEQS, 0x150), (54, 0x160), (55, 0x170),
    (S_O_SEQS, 0x180), (56, 0x190), (57, 0x1a0))


class MhaKernel:
    def __init__(self, func: Function, cfg: MhaConfig) -> None:
        self.func: Function = func
        self.cfg: MhaConfig = cfg
        self.I: CDNA3 = CDNA3(func)
        self.s: SRegFile = sregs(102)
        self.v: VRegFile = vregs(256)

    def label(self, name: str) -> None:
        self.I.label(name)

    # ------------------------------------------------------------------------------------------------ prologue
    def load_arguments(self) -> None:
        I, s = self.I, self.s
        I.s_and_b32(s[1], s[1], 0xffff)
        I.s_mov_b32(s[S_TILE], s[S_TG_X])
        I.s_mov_b32(s[S_HEAD], s[S_TG_Y])
        I.s_mov_b32(s[S_BATCH], s[S_TG_Z])
        for reg, offset in SCALAR_ARGS_X2:
            I.s_load_dwordx2(s[reg:reg + 1], s[0:1], offset)
        for reg, offset in SCALAR_ARGS:
            I.s_load_dword(s[reg], s[0:1], offset)
        for reg, offset in ((S_Q_DESCALE, 0x200), (S_K_DESCALE, 0x210), (S_V_DESCALE, 0x220)):
            I.s_load_dwordx2(s[reg:reg + 1], s[0:1], offset)
        for i in range(6):
            I.s_load_dword(s[S_DESC_Q_BS + i], s[0:1], 0x230 + 0x10 * i)
        I.s_load_dword(s[S_DESC_K_HEAD_STRIDE], s[0:1], 0x2d0)
        I.s_load_dword(s[S_SCHED_GROUPS], s[0:1], 0x2c0)
        I.s_load_dwordx2(s[S_PAGES:S_PAGES + 1], s[0:1], 0x1b0)
        I.s_load_dwordx2(s[S_INDPTR:S_INDPTR + 1], s[0:1], 0x1c0)
        I.s_load_dword(s[S_K_PAGE_STRIDE], s[0:1], 0x1e0)
        I.s_load_dword(s[S_V_PAGE_STRIDE], s[0:1], 0x1f0)
        I.s_load_dword(s[S_TOTAL_PAGES], s[0:1], 0x1d0)
        I.s_load_dwordx2(s[S_CU_SEQLENS_Q:S_CU_SEQLENS_Q + 1], s[0:1], 0x2e0)
        I.s_load_dwordx2(s[S_SEQLENS_KV:S_SEQLENS_KV + 1], s[0:1], 0x2f0)

    def thread_ids(self) -> None:
        """v0 = lane, s62 = wave. Per-lane row and LDS offsets of the MFMA layouts"""
        I, s, v = self.I, self.s, self.v
        t0, t1, t2 = v[184], v[185], v[186]
        I.v_lshrrev_b32(v[1], 10, v[0])
        I.v_lshrrev_b32(v[2], 10, v[1])
        I.v_and_b32(v[2], 0x3ff, v[2])
        I.v_and_b32(v[1], 0x3ff, v[1])
        I.v_and_b32(v[0], 0x3ff, v[0])
        I.v_lshrrev_b32(v[3], 6, v[0])
        I.v_and_b32(v[0], 63, v[0])
        I.v_readfirstlane_b32(s[S_WAVE], v[3])
        # v198 = (lane % 32) / 4 + lane / 32 * 32
        I.v_and_b32(t0, 31, v[0])
        I.v_lshrrev_b32(t0, 2, t0)
        I.v_lshrrev_b32(t1, 5, v[0])
        I.v_lshlrev_b32(t1, 5, t1)
        I.v_add_u32(v[198], t0, t1)
        # v199 = lane / 16 * 16 + (lane / 8) % 2
        I.v_lshrrev_b32(t0, 4, v[0])
        I.v_lshlrev_b32(t0, 4, t0)
        I.v_lshrrev_b32(t1, 3, v[0])
        I.v_and_b32(t1, 1, t1)
        I.v_add_u32(v[199], t0, t1)
        # v200 = lane / 32 * 16 + (lane % 32) / 8 * 1024 + (lane % 8) * 64: LDS offset of the Q fragment
        I.v_lshrrev_b32(t0, 5, v[0])
        I.v_lshlrev_b32(t0, 4, t0)
        I.v_and_b32(t1, 31, v[0])
        I.v_lshrrev_b32(t1, 3, t1)
        I.v_mul_i32_i24(t1, 0x400, t1)
        I.v_and_b32(t2, 7, v[0])
        I.v_lshlrev_b32(t2, 6, t2)
        I.v_add3_u32(v[200], t0, t1, t2)
        I.v_lshrrev_b32(t0, 5, v[0])
        I.v_lshlrev_b32(v[195], 2, t0)                 # first key column of the lane in an S tile
        I.s_mul_i32(s[S_T0], s[S_WAVE], 32)
        I.v_and_b32(v[196], 31, v[0])
        I.v_add_u32(v[196], s[S_T0], v[196])           # query row of the lane in the tile
        I.v_and_b32(t1, 12, v[0])
        I.v_and_b32(t0, 15, v[0])
        I.v_add_u32(t0, t0, t1)
        I.v_add_u32(v[252], t0, v[195])
        I.v_xor_b32(v[253], 32, v[0])                  # lane ^ 32, for the row max exchange
        I.v_lshlrev_b32(v[253], 2, v[253])

    def lds_addresses(self) -> None:
        I, s, v = self.I, self.s, self.v
        t0, t1 = v[184], v[185]
        # Q fragment of the wave: (wave / 2) * 8 KiB + (wave % 2) * 512
        I.s_lshr_b32(s[S_T0], s[S_WAVE], 1)
        I.s_mul_i32(s[S_T0], s[S_T0], 0x2000)
        I.s_add_u32(s[S_T0], s[S_T0], 0)
        I.s_and_b32(s[S_T1], s[S_WAVE], 1)
        I.s_lshl_b32(s[S_T1], s[S_T1], 9)
        I.s_add_u32(s[S_T0], s[S_T1], s[S_T0])
        I.v_add_u32(v[205], s[S_T0], v[200])
        # K fragment, bank swizzled
        I.v_add_u32(v[218], 0, v[200])
        I.v_lshrrev_b32(t0, 7, v[218])
        I.v_and_b32_e64(t0, t0, 16)
        I.v_xor_b32(v[218], v[218], t0)
        # V fragment, bank swizzled, at 32 KiB
        I.v_lshlrev_b32(v[219], 4, v[0])
        I.v_lshrrev_b32(t0, 2, v[0])
        I.v_lshrrev_b32(t1, 3, v[0])
        I.v_xor_b32(t0, t0, t1)
        I.v_and_b32_e64(t0, t0, 1)
        I.v_lshlrev_b32(t0, 7, t0)
        I.v_lshrrev_b32(t1, 1, t0)
        I.v_or_b32(t0, t0, t1)
        I.v_xor_b32(v[219], v[219], t0)
        I.v_lshrrev_b32(t0, 7, v[219])
        I.v_and_b32(t1, 7, t0)
        I.v_lshlrev_b32(t1, 4, t1)
        I.v_xor_b32(v[219], v[219], t1)
        I.v_and_b32(t0, 1, t0)
        I.v_lshlrev_b32(t0, 6, t0)
        I.v_xor_b32(v[219], v[219], t0)
        I.v_add_u32(v[219], 0x8000, v[219])
        # K store base of the wave (m0): ((wave / 2) * 4 + wave % 2) * 2 KiB
        I.s_lshr_b32(s[S_T0], s[S_WAVE], 1)
        I.s_mul_i32(s[S_T0], s[S_T0], 4)
        I.s_and_b32(s[S_T1], s[S_WAVE], 1)
        I.s_add_u32(s[S_T0], s[S_T0], s[S_T1])
        I.s_mul_i32(s[71], s[S_T0], 0x800)
        I.s_add_u32(s[71], 0, s[71])
        # V store base
        I.s_and_b32(s[S_T1], s[S_WAVE], 3)
        I.s_mul_i32(s[S_T1], s[S_T1], 0x1000)
        I.s_add_u32(s[72], 0x8000, s[S_T1])
        I.s_and_b32(s[73], s[S_WAVE], 3)
        I.s_lshl_b32(s[73], s[73], 10)
        I.v_mov_b32(v[197], 0xff800000)                # -inf

    def p_scale(self) -> None:
        """s94 = min(log2(p_scale[batch][head]), 7.75), 0 without p_scale"""
        I, s, v = self.I, self.s, self.v
        ptr, t = s[S_T0:S_T1], s[95]
        I.s_mov_b32(s[S_P_SCALE_LOG], 0)
        I.s_load_dwordx2(ptr, s[0:1], 0x290)
        I.s_waitcnt(lgkmcnt(0))
        I.s_or_b32(t, s[S_T0], s[S_T1])
        I.s_cmp_eq_u32(t, 0)
        I.s_cbranch_scc1("no_p_scale")
        I.s_and_b32(s[S_T1], s[S_T1], 0xffff)
        for stride, index in ((0x2a0, S_BATCH), (0x2b0, S_HEAD)):
            I.s_load_dword(t, s[0:1], stride)
            I.s_waitcnt(lgkmcnt(0))
            I.s_mul_i32(t, s[index], t)
            I.s_add_u32(s[S_T0], s[S_T0], t)
            I.s_addc_u32(s[S_T1], s[S_T1], 0)
        I.s_load_dword(t, ptr, 0)
        I.s_waitcnt(lgkmcnt(0))
        I.v_mov_b32(v[184], t)
        I.v_log_f32(v[184], v[184])
        I.s_nop(4)
        I.v_readfirstlane_b32(s[S_P_SCALE_LOG], v[184])
        I.s_min_i32(s[S_P_SCALE_LOG], s[S_P_SCALE_LOG], 0x40f80000)
        self.label("no_p_scale")

    def batch_setup(self) -> None:
        """Pages of the batch (kv_indptr), KV length (seqlens_kvcache), query rows (cu_seqlens_q), descale pointers"""
        I, s, v = self.I, self.s, self.v
        t0, t1 = s[S_T0], s[S_T1]
        I.s_mul_i32(t0, s[S_BATCH], 4)
        I.s_and_b32(s[S_INDPTR + 1], s[S_INDPTR + 1], 0xffff)
        I.s_and_b32(s[S_PAGES + 1], s[S_PAGES + 1], 0xffff)
        I.s_add_u32(s[S_INDPTR], t0, s[S_INDPTR])
        I.s_addc_u32(s[S_INDPTR + 1], 0, s[S_INDPTR + 1])
        I.s_load_dword(s[84], s[S_INDPTR:S_INDPTR + 1], 0)
        I.s_load_dword(s[85], s[S_INDPTR:S_INDPTR + 1], 4)
        I.s_waitcnt(lgkmcnt(0))
        # buffer descriptor of the page indices [indptr[b], indptr[b + 1])
        I.s_sub_u32(t0, s[85], s[84])
        I.s_lshl_b32(t0, t0, 2)
        I.s_mov_b32(s[S_PAGES + 2], t0)
        I.s_mov_b32(s[S_PAGES + 3], 0x20000)
        I.s_or_b32(s[S_PAGES + 1], s[S_PAGES + 1], 0)
        I.s_lshl_b32(t0, s[84], 2)
        I.s_add_u32(s[S_PAGES], t0, s[S_PAGES])
        I.s_addc_u32(s[S_PAGES + 1], 0, s[S_PAGES + 1])
        I.s_lshl_b32(t0, s[S_BATCH], 2)
        I.s_and_b32(s[S_SEQLENS_KV + 1], s[S_SEQLENS_KV + 1], 0xffff)
        I.s_add_u32(s[S_SEQLENS_KV], s[S_SEQLENS_KV], t0)
        I.s_addc_u32(s[S_SEQLENS_KV + 1], s[S_SEQLENS_KV + 1], 0)
        I.s_load_dword(s[S_KV_LEN], s[S_SEQLENS_KV:S_SEQLENS_KV + 1], 0)
        I.s_and_b32(s[S_CU_SEQLENS_Q + 1], s[S_CU_SEQLENS_Q + 1], 0xffff)
        I.s_add_u32(s[S_CU_SEQLENS_Q], s[S_CU_SEQLENS_Q], t0)
        I.s_addc_u32(s[S_CU_SEQLENS_Q + 1], s[S_CU_SEQLENS_Q + 1], 0)
        I.s_load_dword(s[84], s[S_CU_SEQLENS_Q:S_CU_SEQLENS_Q + 1], 0)
        I.s_load_dword(s[85], s[S_CU_SEQLENS_Q:S_CU_SEQLENS_Q + 1], 4)
        # gqa -> log2(gqa) for gqa in 1, 2, 4, 8, 16
        I.s_mov_b32(t0, 0)
        for i, n in enumerate((2, 4, 8, 16)):
            I.s_cmp_ge_u32(s[S_GQA], n)
            I.s_cselect_b32(t1, 1, 0)
            I.s_add_u32(s[S_GQA] if i == 3 else t0, t0, t1)
        for reg in (S_Q_DESCALE, S_K_DESCALE, S_V_DESCALE):
            I.s_and_b32(s[reg + 1], s[reg + 1], 0xffff)
        # q descale + head * Hs
        I.s_mul_i32(t1, s[S_HEAD], s[S_DESC_Q_HS])
        self.add64(S_Q_DESCALE, t1)
        # k descale + kv head * head stride
        I.s_lshr_b32(t1, s[S_HEAD], s[S_GQA])
        I.s_mul_i32(t0, t1, s[S_DESC_K_HEAD_STRIDE])
        self.add64(S_K_DESCALE, t0)
        # v descale + batch * Bs + kv head * Hs
        I.s_lshr_b32(t1, s[S_HEAD], s[S_GQA])
        I.s_mul_i32(t0, s[S_BATCH], s[S_DESC_V_BS])
        I.s_mul_i32(t1, t1, s[S_DESC_V_HS])
        I.s_add_u32(t0, t0, t1)
        self.add64(S_V_DESCALE, t0)
        I.s_load_dword(s[S_V_SCALE], s[S_V_DESCALE:S_V_DESCALE + 1], 0)
        I.v_mov_b32(v[222], 16)
        I.v_mov_b32(v[223], 1)
        I.s_mov_b32(s[40], 0)
        I.s_mov_b32(s[41], 0x100)
        I.s_mov_b32(s[44], 0)
        I.s_mov_b32(s[45], 0x100)
        I.s_mov_b32(s[46], 0)
        I.s_mov_b32(s[42], 0)
        I.s_mov_b32(s[49], 0)
        I.s_mov_b32(s[51], 1)
        I.s_mov_b32(s[48], -1)
        I.s_mov_b32(s[50], 0)
        I.s_mov_b32(s[43], s[S_KV_LEN])
        I.s_mov_b32(s[47], s[S_KV_LEN])
        I.s_waitcnt(lgkmcnt(0))
        I.s_sub_u32(s[S_Q_LEN], s[85], s[84])
        I.s_mov_b32(s[S_Q_START], s[84])
        I.s_mov_b32(s[43], s[S_KV_LEN])
        I.s_mov_b32(s[47], s[S_KV_LEN])
        # q descale + first row * Bs
        I.s_mul_i32(t0, s[S_Q_START], s[S_DESC_Q_BS])
        self.add64(S_Q_DESCALE, t0)
        I.v_and_b32(v[255], 15, v[252])
        I.v_mul_lo_u32(v[255], v[255], s[S_DESC_K_HS])
        # exit if the tile is past the query rows
        self.last_tile(t1)
        I.s_cmp_le_u32(s[S_TILE], t1)
        I.s_cbranch_scc1("tile_setup")
        I.s_endpgm()

    def add64(self, reg: int, value) -> None:
        I, s = self.I, self.s
        I.s_add_u32(s[reg], s[reg], value)
        I.s_addc_u32(s[reg + 1], s[reg + 1], 0)

    def last_tile(self, dst) -> None:
        """dst = ceil(q_len / 256) - 1"""
        I, s = self.I, self.s
        I.s_add_u32(dst, s[S_Q_LEN], 0xff)
        I.s_lshr_b32(dst, dst, 8)
        I.s_sub_u32(dst, dst, 1)

    def srd(self, reg: int, size) -> None:
        """Buffer descriptor s[reg:reg+3] from the 48 bit address in s[reg:reg+1]. size: a register or (a, b) for a * b"""
        I, s = self.I, self.s
        I.s_mov_b32(s[reg + 2], 0x80000000)
        I.s_mov_b32(s[reg + 3], 0x20000)
        I.s_and_b32(s[reg + 1], s[reg + 1], 0xffff)
        I.s_or_b32(s[reg + 1], s[reg + 1], 0)
        if isinstance(size, tuple):
            I.s_mul_i32(s[S_T0], *size)
            size = s[S_T0]
        I.s_mov_b32(s[reg + 2], size)

    def wave_rows(self, dst) -> None:
        """dst = (wave / 2) * 64 + (wave % 2) * 16: first row of the wave in the Q tile"""
        I, s = self.I, self.s
        I.s_lshr_b32(dst, s[S_WAVE], 1)
        I.s_lshl_b32(dst, dst, 6)
        I.s_and_b32(s[S_T1], s[S_WAVE], 1)
        I.s_lshl_b32(s[S_T1], s[S_T1], 4)
        I.s_add_u32(dst, dst, s[S_T1])

    def tile_setup(self) -> None:
        """Softmax scale, base addresses of the head and batch, buffer descriptors, per-lane addresses"""
        I, s, v = self.I, self.s, self.v
        t0, t1 = s[S_T0], s[S_T1]
        self.label("tile_setup")
        I.v_mov_b32(v[184], s[S_SCALE])
        I.v_mul_f32(v[185], 0x3fb8aa3b, v[184])         # scale * log2(e)
        I.v_readfirstlane_b32(s[S_SCALE], v[184])
        I.v_readfirstlane_b32(s[S_SCALE_LOG2E], v[185])
        I.s_mov_b32(s[S_SCALE_LOG2E + 1], s[S_SCALE_LOG2E])
        # K, V + kv head * Hs
        for reg, hs in ((S_K, 52), (S_V, 54)):
            I.s_lshr_b32(t1, s[S_HEAD], s[S_GQA])
            I.s_mul_i32(t1, t1, s[hs])
            self.add64(reg, t1)
        # Q, O + batch * Bs + head * Hs
        I.s_mul_i32(t0, s[S_BATCH], s[S_Q_BS])
        I.s_mul_i32(t1, s[S_HEAD], s[S_Q_HS])
        I.s_add_u32(t1, t1, t0)
        self.add64(S_Q, t1)
        I.s_mul_i32(t0, s[S_BATCH], s[57])
        I.s_mul_i32(t1, s[S_HEAD], s[56])
        I.s_add_u32(t0, t0, t1)
        self.add64(S_O, t0)
        # + first row of the batch in packed Q and O
        I.s_mul_i32(t0, s[S_Q_START], s[S_Q_SEQS])
        self.add64(S_Q, t0)
        I.s_mul_i32(t0, s[S_Q_START], s[S_O_SEQS])
        self.add64(S_O, t0)
        self.srd(S_Q, s[S_Q_TS])
        self.srd(S_K, (s[S_KV_LEN], s[S_K_SEQS]))
        self.srd(S_V, (s[S_KV_LEN], s[S_V_SEQS]))
        self.srd(S_O, (0x100, s[S_O_SEQS]))
        # paged: the K and V buffers span all pages
        I.s_mul_i32(t0, s[S_TOTAL_PAGES], s[S_K_PAGE_STRIDE])
        I.s_mov_b32(s[S_K + 2], t0)
        I.s_mul_i32(t0, s[S_TOTAL_PAGES], s[S_V_PAGE_STRIDE])
        I.s_mov_b32(s[S_V + 2], t0)
        # Q load addresses: rows wave_rows + v198 and 8 rows further, 16 bytes per lane % 4
        self.wave_rows(t0)
        I.v_add_u32(v[184], t0, v[198])
        I.v_and_b32(v[185], 3, v[0])
        I.v_lshlrev_b32(v[185], 4, v[185])
        I.v_mul_i32_i24(v[201], s[S_Q_SEQS], v[184])
        I.v_add_u32(v[201], v[201], v[185])
        I.s_lshl_b32(t1, s[S_Q_SEQS], 3)
        I.v_add_u32(v[202], t1, v[201])
        # Q store base (m0) of the wave
        I.s_lshr_b32(t0, s[S_WAVE], 1)
        I.s_mul_i32(t0, t0, 4)
        I.s_and_b32(t1, s[S_WAVE], 1)
        I.s_add_u32(t0, t0, t1)
        I.s_mul_i32(s[70], t0, 0x800)
        # v182: token of the lane within a page of 16
        self.wave_rows(t0)
        I.v_add_u32(v[184], t0, v[198])
        I.v_and_b32(v[185], 1, v[0])
        I.v_lshlrev_b32(v[185], 3, v[185])
        I.v_add_u32(v[182], v[184], v[185])
        I.v_and_b32(v[182], 15, v[182])
        # v206: byte offset of the page index the lane loads
        self.wave_rows(t0)
        I.v_add_u32(v[184], t0, v[198])
        I.v_and_b32(v[185], 1, v[0])
        I.v_lshlrev_b32(v[185], 3, v[185])
        I.v_add_u32(v[184], v[184], v[185])
        I.v_lshrrev_b32(v[185], 1, v[0])
        I.v_and_b32(v[185], 1, v[185])
        I.v_lshlrev_b32(v[185], 7, v[185])
        I.v_add_u32(v[184], v[184], v[185])
        I.v_lshrrev_b32(v[184], 4, v[184])
        I.v_lshlrev_b32(v[206], 2, v[184])
        # v180: page slot of the V rows of the lane
        I.s_and_b32(t0, s[S_WAVE], 3)
        I.s_lshl_b32(t0, t0, 5)
        I.v_lshrrev_b32(v[184], 3, v[0])
        I.v_lshlrev_b32(v[184], 2, v[184])
        I.v_add_u32(v[180], t0, v[184])
        I.v_and_b32(v[180], 15, v[180])
        I.v_and_b32(v[184], 32, v[0])
        I.v_lshrrev_b32(v[208], 1, v[184])
        # v220: O store offset of the lane
        I.s_lshl_b32(t0, s[S_WAVE], 5)
        I.v_and_b32(v[184], 31, v[0])
        I.v_add_u32_e64(v[184], v[184], t0)
        I.v_lshrrev_b32(v[185], 5, v[0])
        I.v_mul_i32_i24(v[185], 16, v[185])
        I.v_mul_i32_i24(v[186], s[S_O_SEQS], v[184])
        I.v_add_u32(v[220], v[185], v[186])
        # base addresses of Q and O, the descriptors move per tile
        I.s_mov_b32(s[52], s[S_Q])
        I.s_mov_b32(s[53], s[S_Q + 1])
        I.s_mov_b32(s[54], s[S_O])
        I.s_mov_b32(s[55], s[S_O + 1])
        self.last_tile(s[S_LAST_TILE])
        I.s_mov_b32(s[S_Q_START], 0)
        I.s_sub_u32(s[S_QT], s[S_LAST_TILE], s[S_TILE])  # causal: the last tiles have the most work, go first

    def tile_start(self) -> None:
        """Per query tile: Q and O descriptors, causal key limit, accumulators, q descale, first page indices"""
        I, s, v = self.I, self.s, self.v
        t0, t1 = s[S_T0], s[S_T1]
        self.label("tile_loop")
        I.s_mul_i32(t1, s[S_Q_TS], s[S_QT])
        I.s_add_u32(s[S_Q], s[52], t1)
        I.s_addc_u32(s[S_Q + 1], s[53], 0)
        I.s_mul_i32(t1, 0x100, s[S_QT])
        I.s_mul_i32(t1, t1, s[S_O_SEQS])
        I.s_add_u32(s[S_O], s[54], t1)
        I.s_addc_u32(s[S_O + 1], s[55], 0)
        I.s_mul_i32(s[S_ROW0], s[S_QT], 0x100)
        # keys the tile sees: kv_len - q_len + last row + 1, rounded up to 128, at most kv_len
        I.s_sub_i32(t0, s[S_KV_LEN], s[S_Q_LEN])
        I.s_add_i32(t0, t0, s[S_ROW0])
        I.s_addk_i32(t0, 0x17f)
        I.s_and_b32(t0, t0, 0xffffff80)
        I.s_cmp_lt_i32(t0, s[S_KV_LEN])
        I.s_cselect_b32(s[S_KV_END], t0, s[S_KV_LEN])
        # rows of the tile
        I.s_mul_i32(t0, s[S_QT], 0x100)
        I.s_sub_u32(t0, s[S_Q_LEN], t0)
        I.s_cmp_le_u32(t0, 0x100)
        I.s_cselect_b32(t0, t0, 0x100)
        I.s_mul_i32(t1, t0, s[S_Q_SEQS])
        I.s_mov_b32(s[S_Q + 2], t1)
        I.s_mul_i32(t1, t0, s[S_O_SEQS])
        I.s_mov_b32(s[S_O + 2], t1)
        for i in range(V_O, V_O + 64, 2):
            I.v_mov_b64(v[i:i + 1], 0)
        I.v_mov_b32(v[V_MAX], 0xff800000)
        I.v_mov_b64(v[188:189], 0)
        I.v_mov_b64(v[190:191], 0)              # v190: row sum
        # q descale of the row of the lane
        I.v_add_u32(v[184], s[S_ROW0], v[196])
        I.s_sub_i32(t0, s[S_Q_LEN], 1)
        I.v_min_i32_e64(v[184], v[184], t0)
        I.v_mul_lo_u32(v[184], s[S_DESC_Q_BS], v[184])
        I.global_load_dword(v[V_Q_DESCALE], v[184], s[S_Q_DESCALE:S_Q_DESCALE + 1])
        I.s_mov_b32(s[S_KV], 0)
        self.load_k_pages(0)
        I.s_cmp_lt_i32(s[S_WAVE], 4)
        I.s_cbranch_scc0("path_b")

    def load_k_pages(self, ahead: int) -> None:
        """v248..v251: page indices of the keys s68 + ahead + v252 + 32 i, for the per-token K descale"""
        I, s, v = self.I, self.s, self.v
        I.v_add_u32(v[184], s[S_KV], v[252])
        if ahead:
            I.v_add_u32(v[184], ahead, v[184])
        for i in range(4):
            I.v_add_u32(v[185], 32 * i, v[184])
            I.v_lshrrev_b32(v[185], 4, v[185])
            I.v_lshlrev_b32(v[185], 2, v[185])
            I.buffer_load_dword(v[V_K_PAGE + i], v[185], s[S_PAGES:S_PAGES + 3], 0, offen=1)

    # ------------------------------------------------------------------------------------------------ loads
    def q_to_lds(self) -> None:
        """Q tile -> LDS: rows v201 (v203) and v201 + 8 (v204), 4 lanes per row. The row offsets are spread over the lanes
        with ds_bpermute, then buffer_load ... lds writes 256 bytes per instruction at m0"""
        I, s, v = self.I, self.s, self.v
        I.v_mov_b32(v[203], v[201])
        I.v_mov_b32(v[204], v[202])
        addr = v[224:227]
        for target, src, offset in ((0, v[203], 0), (0x400, v[204], 0), (0x1000, v[203], 64), (0x1400, v[204], 64)):
            I.v_and_b32(v[184], -4, v[0])
            I.v_and_b32(v[185], 3, v[0])
            I.v_lshlrev_b32(v[185], 2, v[185])
            for j in range(4):
                I.v_add_u32(v[186], 64 * j, v[184])
                I.ds_bpermute_b32(addr[j], v[186], src)
            I.s_waitcnt(lgkmcnt(0))
            for j in range(4):
                I.v_add_u32(addr[j], v[185], addr[j])
                I.s_add_u32(m0, s[70], target + 0x100 * j - offset)
                I.buffer_load_dword(None, addr[j], s[S_Q:S_Q + 3], 0, offen=1, offset12=offset or None, lds=1)

    def causal_limits(self) -> None:
        """v194: keys < v194 are visible to the row of the lane. s69: keys below are visible to every row of the tile"""
        I, s, v = self.I, self.s, self.v
        t0 = s[S_T0]
        I.s_sub_i32(t0, s[S_KV_LEN], s[S_Q_LEN])
        I.s_add_i32(t0, t0, s[S_ROW0])
        I.s_addk_i32(t0, 0x1)
        I.v_add_u32(v[V_KV_LIMIT], t0, v[196])
        I.v_cmp_lt_i32_e64(vcc, v[V_KV_LIMIT], s[S_KV_END])
        I.v_mov_b32(v[184], s[S_KV_END])
        I.v_cndmask_b32(v[V_KV_LIMIT], v[184], v[V_KV_LIMIT], vcc)
        I.s_cmp_lt_i32(t0, s[S_KV_END])
        I.s_cselect_b32(t0, t0, s[S_KV_END])
        I.s_and_b32(s[S_KV_FULL], t0, 0xffffff80)
        I.v_mov_b32(v[221], v[220])

    def q_to_registers(self) -> None:
        I, s, v = self.I, self.s, self.v
        I.s_waitcnt(vmcnt(0))
        I.s_barrier()
        for i, offset in enumerate((0, 8, 32, 40, 4096, 4104, 4128, 4136)):
            I.ds_read_b64(v[V_Q + 2 * i:V_Q + 2 * i + 1], v[205], offset16=offset or None)
        I.s_waitcnt(lgkmcnt(0))
        I.s_barrier()

    def k_addresses(self, quads: tuple[int, int]) -> None:
        """64 bit addresses of the K rows of two pages (v180 lanes quads[i]) -> v[228:243], spread over the lanes"""
        I, s, v = self.I, self.s, self.v
        for i, q in enumerate(quads):
            lo, hi = v[211 + 2 * i], v[212 + 2 * i]
            I.v_mov_b32_dpp(v[184], v[180], quad_perm=(q, q, q, q), row_mask=0xf, bank_mask=0xf)
            I.v_mul_lo_u32(lo, v[184], s[S_K_PAGE_STRIDE])
            I.v_mul_hi_u32(hi, v[184], s[S_K_PAGE_STRIDE])
            I.v_mul_i32_i24_dpp(v[187], v[182], v[222], quad_perm=(q, q, q, q), row_mask=0xf, bank_mask=0xf)
            I.v_add_u32(v[187], v[210], v[187])
            I.v_add_co_u32(lo, vcc, lo, v[187])
            I.v_addc_co_u32_e64(hi, vcc, hi, 0, vcc)
            I.v_add_co_u32(lo, vcc, lo, v[2])
            I.v_addc_co_u32(hi, vcc, hi, v[3], vcc)
        I.v_and_b32(v[184], -4, v[0])
        I.s_and_b32(s[S_T1], s[S_WAVE], 1)
        I.s_lshl_b32(s[S_T1], s[S_T1], 2)
        for i in range(2):
            for j in range(4):
                I.v_add_u32(v[186], 64 * j, v[184])
                I.v_xor_b32(v[186], s[S_T1], v[186])
                I.ds_bpermute_b32(v[228 + 4 * i + j], v[186], v[211 + 2 * i])
                I.ds_bpermute_b32(v[236 + 4 * i + j], v[186], v[212 + 2 * i])

    def k_to_lds(self, i: int, target: int, offset: int) -> None:
        """One quarter of a K tile -> LDS at s71 + target: page addresses i (v[228+4i:], v[236+4i:]), byte offset"""
        I, s, v = self.I, self.s, self.v
        I.v_and_b32(v[186], 3, v[0])
        I.v_lshlrev_b32(v[186], 2, v[186])
        for j in range(4):
            I.v_add_co_u32(v[184], vcc, v[228 + 4 * i + j], v[186])
            I.v_addc_co_u32_e64(v[185], vcc, v[236 + 4 * i + j], 0, vcc)
            I.s_add_u32(m0, s[71], target + 0x100 * j - offset)
            I.global_load_lds_dword(v[184:185], OFF, offset13s=offset or None)

    def k_tile_to_lds(self, buf: int) -> list:
        """The four quarters of K tile buffer buf (16 KiB each)"""
        return [partial(self.k_to_lds, i, buf * 0x4000 + target, offset) for i, target, offset in
                ((0, 0, 0), (1, 0x400, 0), (0, 0x1000, 1024), (1, 0x1400, 1024))]

    def load_page_index(self, path_a: bool) -> None:
        """Waves 0-3: page indices of the next two K tiles into v180"""
        I, s, v = self.I, self.s, self.v
        I.v_add_u32(v[186], v[207], v[206])
        I.buffer_load_dword(v[180], v[186], s[S_PAGES:S_PAGES + 3], 0, offen=1)
        I.v_add_u32(v[207], 64, v[207])

    def load_v_pages(self, half: int) -> None:
        """Waves 4-7: page indices of the next two V tiles, 4 per tile (V_PAGES)"""
        I, s, v = self.I, self.s, self.v
        I.v_add_u32(v[186], v[209], v[208])
        if half:
            I.v_add_u32(v[186], 32, v[186])
        for i, reg in enumerate(V_PAGES[half]):
            I.buffer_load_dword(v[reg], v[186], s[S_PAGES:S_PAGES + 3], 0, offen=1, offset12=4 * i or None)
        if half:
            I.v_add_u32(v[209], 64, v[209])

    def v_load(self, page: int, i: int) -> None:
        """16 bytes of V rows of a page -> v[228 + 4 i:]"""
        I, s, v = self.I, self.s, self.v
        I.v_mul_lo_u32(v[184], v[page], s[S_V_PAGE_STRIDE])
        I.v_mul_hi_u32(v[185], v[page], s[S_V_PAGE_STRIDE])
        I.v_add_co_u32(v[184], vcc, v[184], v[2])
        I.v_addc_co_u32(v[185], vcc, v[185], v[3], vcc)
        I.global_load_dwordx4(v[228 + 4 * i:231 + 4 * i], v[184:185], OFF)

    def v_to_lds(self, target: int) -> None:
        """V registers v[228:243] -> LDS, transposed for the P @ V B operand, at s73.. + target"""
        I, s, v = self.I, self.s, self.v
        I.v_and_b32(v[184], 32, v[0])
        I.v_lshlrev_b32(v[186], 6, v[184])
        I.s_and_b32(s[S_T0], s[S_WAVE], 3)
        I.s_lshl_b32(s[S_T0], s[S_T0], 12)
        I.v_add_u32(v[186], s[S_T0], v[186])
        I.v_add_u32(v[186], target, v[186])
        I.v_xor_b32(v[185], 0x240, v[219])
        I.v_cmp_eq_u32(vcc, 0, v[184])
        for half in range(2):
            if half:
                I.v_cndmask_b32(v[187], v[219], v[185], vcc)
            else:
                I.v_cndmask_b32(v[187], v[185], v[219], vcc)
            I.v_add_u32(v[187], v[187], v[186])
            I.v_add_u32(v[184], 0x400, v[187])
            for i, addr in enumerate((v[187], v[187], v[184], v[184])):
                a, b = 228 + 4 * i + half, 230 + 4 * i + half
                if i % 2:
                    I.ds_write2_b32(addr, v[a], v[b], offset0=2, offset1=3)
                else:
                    I.ds_write2_b32(addr, v[a], v[b], offset1=1)

    def k_descales(self) -> None:
        """v248..v251: page index -> per-token K descale"""
        I, s, v = self.I, self.s, self.v
        I.v_mov_b32(v[186], s[S_K_DESCALE])
        I.v_mov_b32(v[187], s[S_K_DESCALE + 1])
        for i in range(4):
            I.v_mul_lo_u32(v[184], v[V_K_PAGE + i], s[S_DESC_K_BS])
            I.v_mul_hi_u32(v[185], v[V_K_PAGE + i], s[S_DESC_K_BS])
            I.v_add_co_u32(v[184], vcc, v[184], v[255])
            I.v_addc_co_u32_e64(v[185], vcc, v[185], 0, vcc)
            I.v_add_co_u32(v[184], vcc, v[184], v[186])
            I.v_addc_co_u32(v[185], vcc, v[185], v[187], vcc)
            I.global_load_dword(v[V_K_PAGE + i], v[184:185], OFF)

    # ------------------------------------------------------------------------------------------------ math
    def frag_read(self, base, offset: int, k: int) -> None:
        """ds_read_b128 of the fragments k, k + 1 of the next MFMA block"""
        v = self.v
        dst = V_K + 4 * (k // 2)
        self.I.ds_read_b128(v[dst:dst + 3], base, offset16=offset or None)

    def k_read(self, kbuf: int, n: int, k: int) -> None:
        """K fragments of S block n from K buffer kbuf"""
        self.frag_read(self.v[218], kbuf * 0x4000 + (n & 1) * 512 + (n >> 1) * 8192 + (0, 32, 4096, 4128)[k // 2], k)

    def v_read(self, vbuf: int, i: int, k: int) -> None:
        """V fragments i (0..15) from V buffer vbuf"""
        self.frag_read(self.v[219], vbuf * 0x4000 + 1024 * i, k)

    def s_gemm(self, buf: int, packets: dict, vm_waits: dict, masked: bool) -> None:
        """S = K @ Q^T for 128 keys, 4 blocks of 32x32, scaled by the K descale of the key, row max into v193"""
        I, v = self.I, self.v
        for n in range(4):
            S = v[V_S + 16 * n:V_S + 16 * n + 15]
            for k in range(8):
                I.s_waitcnt(lgkmcnt(3))
                I.v_mfma_f32_32x32x16_fp8_fp8(S, v[V_K + 2 * k:V_K + 2 * k + 1], v[V_Q + 2 * k:V_Q + 2 * k + 1], S if k else 0)
                for packet in packets.get((n, k), ()):
                    packet()
                if k % 2:
                    if n < 3:
                        self.k_read(buf, n + 1, k)
                    else:
                        self.v_read(buf, k // 2, k)
            if n in vm_waits:
                I.s_waitcnt(vmcnt(vm_waits[n]))
            I.s_nop(3)
            for i in range(16):
                I.v_mul_f32_dpp(S[i], v[V_K_PAGE + n], S[i], row_newbcast=i, row_mask=0xf, bank_mask=0xf)
            if masked:
                self.causal_mask(n)
            for i in range(0, 16, 2):
                I.v_max3_f32(v[193], S[i], S[i + 1], v[193])

    def causal_mask(self, n: int) -> None:
        """S = -inf where the key is not visible to the row: key s68 + v195 + column of the lane >= v194"""
        I, s, v = self.I, self.s, self.v
        I.v_add_u32(v[184], s[S_KV], v[195])
        for i in range(16):
            I.v_add_u32(v[185], 32 * n + 8 * (i // 4) + i % 4, v[184])
            I.v_cmp_lt_i32(vcc, v[185], v[V_KV_LIMIT])
            I.s_nop(0)
            I.v_cndmask_b32(v[V_S + 16 * n + i], v[197], v[V_S + 16 * n + i], vcc)

    def softmax(self, path_a: bool, masked: bool) -> None:
        """Online softmax of 32 rows x 128 keys: exchange the row max with the other half of the wave, P = exp2 with
        a bit trick (P bits = cvt_u32(S * c * 2^23 + (bias - m * c) * 2^23)), O and the row sum rescaled"""
        I, s, v = self.I, self.s, self.v
        t0, t1, t2, t3 = v[184], v[185], v[186], v[187]
        I.s_barrier()
        I.s_setprio(0)
        I.s_barrier()
        I.ds_bpermute_b32(t0, v[253], v[193])
        I.s_barrier()
        I.s_waitcnt(lgkmcnt(0))
        I.v_max_f32(v[193], v[193], t0)
        if masked: # a row without visible keys: max 0 instead of -inf
            I.v_cmp_eq_u32_e64(s[S_T0:S_T1], v[197], v[193])
            I.s_nop(0)
            I.v_cndmask_b32_e64(v[193], v[193], 0, s[S_T0:S_T1])
        I.v_mul_f32_e64(v[188], v[V_Q_DESCALE], s[S_SCALE_LOG2E])
        I.v_mov_b32(v[189], v[188])
        I.v_fma_f32(t0, neg(v[188]), v[193], s[S_P_SCALE_LOG])
        I.v_mov_b32(t1, t0)
        if masked: # exact exp2, the bit trick does not handle -inf
            for i in range(V_S, V_S + 64, 2):
                I.v_pk_fma_f32(v[i:i + 1], v[i:i + 1], v[188:189], v[184:185])
            for i in range(V_S, V_S + 64):
                I.v_exp_f32(v[i], v[i])
        else:
            I.v_mov_b32(t2, 0x4b000000)             # 2^23
            I.v_mov_b32(t3, 0x4e7de250)             # exponent bias in the float bit pattern, with an error correction
            I.v_mul_f32(t1, v[188], t2)
            I.v_fma_f32(t0, t0, t2, t3)
            I.v_mov_b32(t2, t1)
            I.v_mov_b32(t3, t1)
            I.v_mov_b32(t1, t0)
            for i in range(V_S, V_S + 64, 2):
                I.v_pk_fma_f32(v[i:i + 1], v[i:i + 1], v[186:187], v[184:185])
            for i in range(V_S, V_S + 64):
                I.v_cvt_u32_f32(v[i], v[i])
        # rescale factor exp2((m_old - m_new) * c), 0 for the first tile
        I.v_sub_f32(v[188], v[V_MAX], v[193])
        I.v_cmp_eq_u32_e64(s[S_T0:S_T1], v[197], v[V_MAX])
        I.s_nop(0)
        I.v_cndmask_b32_e64(v[188], v[188], 0, s[S_T0:S_T1])
        I.v_mov_b32(v[V_MAX], v[193])
        I.v_mul_f32(v[188], v[188], v[V_Q_DESCALE])
        I.v_mul_f32(v[188], s[S_SCALE_LOG2E], v[188])
        I.v_exp_f32(v[188], v[188])
        I.s_nop(0)
        I.v_mul_f32(v[190], v[188], v[190])
        # row sum
        I.v_pk_add_f32(v[184:185], v[52:53], v[56:57])
        I.v_pk_add_f32(v[186:187], v[54:55], v[58:59])
        for i in range(60, 116, 4):
            I.v_pk_add_f32(v[184:185], v[i:i + 1], v[184:185])
            I.v_pk_add_f32(v[186:187], v[i + 2:i + 3], v[186:187])
        I.v_add_f32(t0, t0, t1)
        I.v_add_f32(t2, t2, t3)
        I.v_add_f32(t0, t0, t2)
        I.v_add_f32(v[190], v[190], t0)
        # P -> fp8
        for i in range(16):
            I.v_cvt_pk_fp8_f32(v[V_S + i], v[V_S + 4 * i], v[V_S + 4 * i + 1])
            I.v_cvt_pk_fp8_f32(v[V_S + i], v[V_S + 4 * i + 2], v[V_S + 4 * i + 3], op_sel=[0, 0, 1])
        I.v_mov_b32(v[189], v[188])
        for i in range(V_O, V_O + 64, 2):
            I.v_pk_mul_f32(v[i:i + 1], v[188:189], v[i:i + 1])
            if i == V_O + 30 and not path_a: # waves 4-7: the V tile is in LDS
                I.s_waitcnt(vmcnt(0))
                I.s_barrier()
        I.s_barrier()
        I.s_barrier()
        if path_a:
            I.s_waitcnt(vmcnt(0))
        I.s_setprio(1)

    def pv_gemm(self, buf: int, packets: dict) -> None:
        """O += P @ V, 4 blocks of 32x32 over 128 keys. The last reads fetch the K fragments of the next tile"""
        I, v = self.I, self.v
        for o in range(4):
            O = v[V_O + 16 * o:V_O + 16 * o + 15]
            for k in range(8):
                I.v_mfma_f32_32x32x16_fp8_fp8(O, v[V_K + 2 * k:V_K + 2 * k + 1], v[V_S + 2 * k:V_S + 2 * k + 1], O)
                for packet in packets.get((o, k), ()):
                    packet()
                if k % 2:
                    if o < 3:
                        self.v_read(buf, 4 * (o + 1) + k // 2, k)
                    else:
                        self.k_read(1 - buf, 0, k)

    # ------------------------------------------------------------------------------------------------ loops
    def loop_head(self, path: str, buf: int, masked: bool) -> None:
        """Unmasked loop: ping checks for the last tile without mask. Masked loop: both check for the end"""
        I, s = self.I, self.s
        if masked:
            self.label(f"masked_{path}" + ("_pong" if buf else ""))
            I.s_cmp_lt_i32(s[S_KV], s[S_KV_END])
            I.s_cbranch_scc0(f"end_{path}")
        elif buf == 0:
            self.label(f"loop_{path}")
            I.s_cmp_lt_i32(s[S_KV], s[S_KV_FULL])
            I.s_cbranch_scc0(f"masked_{path}")

    def loop_tail(self, path: str, buf: int, masked: bool) -> None:
        I, s = self.I, self.s
        I.s_addk_i32(s[S_KV], 0x80)
        if buf:
            I.s_branch(f"masked_{path}" if masked else f"loop_{path}")
        elif not masked:
            I.s_cmp_lt_i32(s[S_KV], s[S_KV_FULL])
            I.s_cbranch_scc0(f"masked_{path}_pong")

    def loop_body_a(self, buf: int, masked: bool) -> None:
        """One KV tile of waves 0-3: S, softmax, P @ V, while loading the next K tile into the other buffer"""
        I, s, v = self.I, self.s, self.v
        self.loop_head("a", buf, masked)
        I.s_waitcnt(vmcnt(0))
        self.k_descales()
        I.v_mov_b32(v[193], v[V_MAX])
        quarters = self.k_tile_to_lds(1 - buf)
        s_packets: dict = {(0, 0): [partial(self.k_addresses, (2, 3) if buf == 0 else (0, 1))],
                           (0, 1): [partial(I.s_waitcnt, lgkmcnt(0)), quarters[0]],
                           (0, 2): [quarters[1]], (0, 3): [quarters[2]], (0, 4): [quarters[3]],
                           (3, 1): [I.s_barrier]}
        if buf == 0:
            s_packets[(0, 5)] = [partial(self.load_page_index, True)]
        self.s_gemm(buf, s_packets, {0: 16}, masked)
        self.softmax(True, masked)
        self.pv_gemm(buf, {(0, 0): [I.s_barrier, partial(self.load_k_pages, 0x80)]})
        self.loop_tail("a", buf, masked)

    def loop_body_b(self, buf: int, masked: bool) -> None:
        """One KV tile of waves 4-7: S, softmax, P @ V, while loading the next V tile into the other buffer"""
        I, s, v = self.I, self.s, self.v
        self.loop_head("b", buf, masked)
        I.s_waitcnt(vmcnt(0))
        self.k_descales()
        I.v_mov_b32(v[193], v[V_MAX])
        pages = V_PAGES[1 - buf]
        s_packets: dict = {(0, k + 1): [partial(self.v_load, pages[k], k)] for k in range(4)}
        if buf == 0:
            s_packets[(0, 5)] = [partial(self.load_v_pages, 0)]
            s_packets[(0, 6)] = [partial(self.load_v_pages, 1)]
        s_packets[(2, 0)] = [partial(I.s_waitcnt, vmcnt(0)), partial(self.v_to_lds, (1 - buf) * 0x4000)]
        base: int = 15 if buf == 0 else 7
        self.s_gemm(buf, s_packets, {n: base - n for n in range(4)}, masked)
        self.softmax(False, masked)
        self.pv_gemm(buf, {(0, 0): [I.s_barrier, partial(self.load_k_pages, 0x80)]})
        self.loop_tail("b", buf, masked)

    # ------------------------------------------------------------------------------------------------ epilogue
    def epilogue(self) -> None:
        """O / row sum * V descale -> bf16 (round to nearest even, NaN kept) -> O, then the next query tile"""
        I, s, v = self.I, self.s, self.v
        self.label("end_a")
        for _ in range(4): # waves 0-3 pass the barriers waves 4-7 have more in their setup
            I.s_barrier()
        self.label("end_b")
        # row sum: the two halves of the wave hold different keys of the same rows
        I.v_mov_b32(v[184], v[190])
        I.s_nop(1)
        I.v_xor_b32(v[224], 32, v[0])
        I.v_lshlrev_b32(v[224], 2, v[224])
        I.ds_bpermute_b32(v[244], v[224], v[190])
        I.ds_bpermute_b32(v[245], v[224], v[184])
        I.s_waitcnt(lgkmcnt(0))
        I.v_and_b32(v[224], 32, v[0])
        I.v_cmp_ne_u32_e64(s[S_T0:S_T1], 0, v[224])
        I.v_cndmask_b32_e64(v[184], v[184], v[244], s[S_T0:S_T1])
        I.v_cmp_eq_u32_e64(s[S_T0:S_T1], 0, v[224])
        I.v_cndmask_b32_e64(v[190], v[190], v[245], s[S_T0:S_T1])
        I.v_add_f32(v[190], v[190], v[184])
        I.v_rcp_f32(v[186], v[190])
        I.v_cmp_eq_u32_e64(s[S_T0:S_T1], 0, v[190])
        I.s_nop(0)
        I.v_cndmask_b32_e64(v[186], v[186], 0, s[S_T0:S_T1])
        I.v_mul_f32(v[186], s[S_V_SCALE], v[186])
        I.v_mov_b32(v[187], v[186])
        for i in range(V_O, V_O + 64, 2):
            I.v_pk_mul_f32(v[i:i + 1], v[i:i + 1], v[186:187])
        I.v_mov_b32(v[225], 0xffff0000)
        I.v_mov_b32(v[226], 0x7fff0000)                 # NaN
        I.v_mov_b32(v[227], 0x7fff)
        for o in range(4):
            for p in range(8):
                for half in range(2):
                    x = v[V_O + 16 * o + 2 * p + half]
                    I.v_cmp_u_f32_e64(s[S_T0:S_T1], x, x)
                    I.v_bfe_u32(v[224], x, 16, 1)
                    I.v_add3_u32(v[224], x, v[224], v[227])
                    I.v_cndmask_b32_e64(v[184 + half], v[224], v[226], s[S_T0:S_T1])
                    if half == 0:
                        I.v_lshrrev_b32(v[184], 16, v[184])
                I.v_and_or_b32(v[V_O + 8 * o + p], v[185], v[225], v[184])
            for j in range(2):
                I.v_add_u32(v[184], 64 * o + 32 * j, v[221])
                r = V_O + 8 * o + 4 * j
                I.buffer_store_dwordx4(v[r:r + 3], v[184], s[S_O:S_O + 3], 0, offen=1)
        # next tile: snake order over the work-groups, s83 groups
        t1 = s[S_T1]
        I.s_add_u32(s[S_ITER], s[S_ITER], 1)
        I.s_and_b32(s[S_T0], s[S_ITER], 1)
        I.s_cmp_eq_u32(s[S_T0], 0)
        I.s_cbranch_scc1("even_iteration")
        I.s_add_u32(t1, s[S_ITER], 1)
        I.s_mul_i32(t1, t1, s[S_SCHED_GROUPS])
        I.s_sub_u32(t1, t1, 1)
        I.s_sub_u32(t1, t1, s[S_TILE])
        I.s_branch("next_tile")
        self.label("even_iteration")
        I.s_mul_i32(t1, s[S_ITER], s[S_SCHED_GROUPS])
        I.s_add_u32(t1, t1, s[S_TILE])
        self.label("next_tile")
        I.s_cmp_le_u32(t1, s[S_LAST_TILE])
        I.s_cbranch_scc0("done")
        I.s_sub_u32(s[S_QT], s[S_LAST_TILE], t1)
        I.s_waitcnt(vmcnt(0) & expcnt(0) & lgkmcnt(0))
        I.s_barrier()
        I.s_branch("tile_loop")
        self.label("done")
        I.s_waitcnt(vmcnt(0) & expcnt(0) & lgkmcnt(0))
        I.s_endpgm()

    # ------------------------------------------------------------------------------------------------ path setup
    def path_setup(self, path_a: bool) -> None:
        I, s, v = self.I, self.s, self.v
        if not path_a:
            self.label("path_b")
        I.s_setprio(1 if path_a else 0)
        if path_a:
            I.v_mov_b32(v[207], 0)
            self.load_page_index(True)
        else:
            I.v_mov_b32(v[209], 0)
            self.load_v_pages(0)
            self.load_v_pages(1)
        self.q_to_lds()
        self.causal_limits()
        if path_a:
            I.v_and_b32(v[184], 3, v[0])
            I.v_lshlrev_b32(v[210], 8, v[184])
            I.v_mov_b32(v[2], s[S_K])
            I.v_mov_b32(v[3], s[S_K + 1])
        else:
            # v213: V column offset of the lane, (lane % 32) with bits 2 and 3 swapped, 16 bytes each
            I.v_and_b32(v[185], 31, v[0])
            I.v_and_b32(v[184], 19, v[185])
            I.v_and_b32(v[186], 8, v[185])
            I.v_lshrrev_b32(v[186], 1, v[186])
            I.v_or_b32(v[184], v[184], v[186])
            I.v_and_b32(v[186], 4, v[185])
            I.v_lshlrev_b32(v[186], 1, v[186])
            I.v_or_b32(v[184], v[184], v[186])
            I.v_lshlrev_b32(v[213], 4, v[184])
            I.s_and_b32(s[S_T0], s[S_WAVE], 3)
            I.s_lshl_b32(s[S_T0], s[S_T0], 9)
            I.v_add_u32(v[213], s[S_T0], v[213])
            I.v_mov_b32(v[184], s[S_V + 1])
            I.v_add_co_u32(v[2], vcc, s[S_V], v[213])
            I.v_addc_co_u32_e64(v[3], vcc, v[184], 0, vcc)
        self.q_to_registers()
        if path_a:
            self.k_addresses((0, 1))
            I.s_waitcnt(lgkmcnt(0))
            for quarter in self.k_tile_to_lds(0):
                quarter()
            I.s_waitcnt(vmcnt(0))
            I.s_barrier()
        else:
            for i, page in enumerate(V_PAGES[0]):
                self.v_load(page, i)
            I.s_waitcnt(vmcnt(0))
            self.v_to_lds(0)
            I.s_waitcnt(lgkmcnt(0))
            I.s_waitcnt(vmcnt(4))
            I.s_barrier()
            I.s_waitcnt(vmcnt(0))
            for _ in range(4):
                I.s_barrier()
            I.s_setprio(1)
        for i, offset in enumerate((0, 32, 4096, 4128)):
            I.ds_read_b128(v[V_K + 4 * i:V_K + 4 * i + 3], v[218], offset16=offset or None)

    def build(self) -> None:
        self.load_arguments()
        self.thread_ids()
        self.lds_addresses()
        self.p_scale()
        self.batch_setup()
        self.tile_setup()
        self.tile_start()
        self.path_setup(True)
        self.loop_body_a(0, False)
        self.loop_body_a(1, False)
        self.path_setup(False)
        self.loop_body_b(0, False)
        self.loop_body_b(1, False)
        for masked_body in (self.loop_body_a, self.loop_body_b):
            masked_body(0, True)
            masked_body(1, True)
        self.epilogue()


@kernel(workgroup_size=512, lds_size=64 * 1024, enable_tid=VGprWorkItemID.X, enable_bid=SGprWorkGroupID.X | SGprWorkGroupID.Y | SGprWorkGroupID.Z)
def fmha_fwd_qkptph(func: Function, cfg: MhaConfig) -> None:
    add_mha_args(func)
    MhaKernel(func, cfg).build()


def generate(cfg: MhaConfig, file: KernelFile | None = None) -> KernelFile:
    if cfg.variant != Variant.PS:
        raise NotImplementedError(f"{cfg.variant.name}: only the ps kernel is reverse engineered")
    knlfile: KernelFile = fmha_fwd_qkptph(file, cfg.entrypoint(), cfg)
    set_mha_kernel_descriptor(knlfile.kernels[cfg.entrypoint()], 256)
    return knlfile
