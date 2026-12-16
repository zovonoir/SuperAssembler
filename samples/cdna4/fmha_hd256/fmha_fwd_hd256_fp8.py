# Copyright Advanced Micro Devices, Inc.
# SPDX-License-Identifier: MIT

"""Reverse engineered generator of the aiter gfx950 FP8 hd256 forward attention kernels (fmha_v3, PRs 3732, 4733, 4971).

    knlfile = generate(FmhaConfig())                    # hsa/gfx950/fmha_v3_fwd/fwd_hd256_fp8.co (PR 4733)
    knlfile = generate(FmhaConfig(paged_varlen=True))   # fwd_hd256_fp8_paged_varlen.co (PR 4971)

Both regenerate the shipped code objects byte for byte (.text and kernel descriptor), see verify.py.

Kernel: one workgroup of 8 waves per (query tile of 256 rows, head, batch). FP8 Q, K, V with per-tensor descales, bf16 O,
optional LSE, no causal mask: keys past the KV length are masked in the last tiles. MFMA v_mfma_f32_32x32x64_f8f6f4 with Q (a[0:31]) and the K / V
fragments (a[32:47]) in AGPRs. LDS 160 KiB: Q, two K buffers at 0x10400, two V buffers at 0x18600, rows padded.

* Waves 0-3 (path A) stream the K tiles of 64 keys into LDS, waves 4-7 (path B) the V tiles. Both compute
  S = K Q^T, softmax and O += P V for 32 query rows per wave, the paths share the tiles through LDS and s_barrier.
* Each path runs a loop over the full 128-key blocks and a masked loop over the rest, each in a ping and a pong copy (LDS buffer 0 / 1).
  Loads of the next tile are "packets" placed after given MFMAs of the S GEMM.
* Softmax: online, row max exchanged between the halves of the wave with v_permlane32_swap. exp2 of unmasked tiles
  is the bit trick cvt_u32(x * 2^23 + 0x4e7de250); it bails out to v_exp_f32 if the max grew so much that the error
  would matter. O is rescaled only if a row max changed. Masked tiles use v_exp_f32.
* Epilogue: LSE = m * scale + ln(sum) if requested, O / sum * V descale -> bf16, 16 byte stores.
* paged_varlen: Q / O / LSE rows start at cu_seqlens_q[batch], the KV length is seqlens_kv[batch]. K and V are in pages
  of a block table (kv_indptr, page indices); the buffer descriptor of K / V moves from page to page, v164 - v166 hold
  the page indices of the next tiles. A tile past the query rows of its batch exits at once.

PR 3732 and PR 4657 shipped earlier versions of fwd_hd256_fp8.co; PR 4733 rewrote it for performance (about 2900 of 4100
instructions differ), only the latest version is covered. The causal variants (fwd_hd256_fp8_causal*.co) are not covered.
"""

from dataclasses import dataclass
from functools import partial

from superasm.function import Function
from superasm.gen.cdna4_isa import CDNA4, SGprWorkGroupID, VGprWorkItemID, expcnt, kernel, lgkmcnt, vmcnt
from superasm.gen.cdna4_regs import m0, vcc
from superasm.kernel import KernelFile
from superasm.operands import FConst
from superasm.regs import AccRegFile, SRegFile, VRegFile, accregs, neg, sregs, vregs

from .aiter_abi import add_fmha_args, set_fmha_kernel_descriptor


@dataclass(frozen=True)
class FmhaConfig:
    paged_varlen: bool = False  # PR 4971: K/V in pages of a block table, Q/O/LSE rows by cu_seqlens_q

    def suffix(self) -> str:
        return "_paged_varlen" if self.paged_varlen else ""

    def entrypoint(self) -> str:
        name: str = f"fmha_fwd_hd256_fp8{self.suffix()}_gfx950"
        return f"_ZN5aiter{len(name)}{name}E"

    def co_name(self) -> str:
        return f"fwd_hd256_fp8{self.suffix()}.co"

    def aiter_path(self) -> str:
        return "hsa/gfx950/fmha_v3_fwd/" + self.co_name()


# scalar registers
S_TG_X, S_TG_Y, S_TG_Z = 2, 3, 4
S_O = 4             # s[4:7] buffer descriptor of O
S_Q = 8
S_K = 12
S_V = 16
S_Q_DESCALE = 20    # s[20:21] pointer, then the value in s33
S_K_DESCALE = 22
S_V_DESCALE = 24
S_SCALE_LOG2E = 26  # s26, s27
S_SCALE = 28
S_Q_LEN = 29
S_Q_TS = 30
S_Q_HS = 31
S_Q_BS = 32
S_Q_SCALE, S_K_SCALE, S_V_SCALE = 33, 34, 35
S_Q_SEQS = 36
S_O_SEQS = 37
S_K_SEQS = 38
S_V_SEQS = 39
S_KV_END = 43
S_ROW0 = 50
S_QT = 57
S_GQA = 58
S_KV_LEN = 59
S_WAVE = 62
S_TILE = 63
S_HEAD = 64
S_BATCH = 65
S_T0, S_T1 = 66, 67
S_KV = 68
S_KV_FULL = 69
S_PAGES = 76        # paged varlen: s[76:79] buffer descriptor of the page indices of the batch
S_KV_INDPTR = 74    # paged varlen: s[74:75] pointer to kv_indptr
S_K_PAGE, S_V_PAGE = 80, 81  # paged varlen: bytes per page of K and V
S_K_BASE = 82       # paged varlen: s[82:83] K base address (first the pointer to seqlens_kv)
S_V_BASE = 84       # paged varlen: s[84:85] V base address (first the first and the end index of the batch)
S_CU_SEQLENS_Q = 86
S_LSE = 88          # s[88:91] buffer descriptor of the LSE output
S_LSE_FLAG = 92
S_LSE_HS = 93
S_Q_HEADS = 94

# (register, kernel argument offset) in the order the kernel loads them
SCALAR_ARGS_X2: tuple[tuple[int, int], ...] = ((S_O, 0x0), (S_Q, 0x10), (S_K, 0x20), (S_V, 0x30), (S_LSE, 0x40))
PAGED_ARGS: tuple[tuple[int, int, int], ...] = ((S_PAGES, 0x1b0, 2), (S_KV_INDPTR, 0x1c0, 2), (S_K_PAGE, 0x1e0, 1), (S_V_PAGE, 0x1f0, 1), (S_CU_SEQLENS_Q, 0x290, 2), (S_K_BASE, 0x2a0, 2))
SCALAR_ARGS: tuple[tuple[int, int], ...] = (
    (S_SCALE, 0x50), (S_Q_LEN, 0x60), (S_Q_SEQS, 0x70), (S_Q_TS, 0x80), (S_Q_HS, 0x90), (S_Q_BS, 0xa0), (S_GQA, 0xb0),
    (S_KV_LEN, 0x110), (S_K_SEQS, 0xc0), (52, 0xd0), (53, 0xe0), (S_LSE_FLAG, 0x100), (S_V_SEQS, 0x150), (54, 0x160),
    (55, 0x170), (S_O_SEQS, 0x180), (56, 0x190), (57, 0x1a0), (S_Q_HEADS, 0x140), (S_LSE_HS, 0x1d0))

# vector registers
V_O = 36            # v[36:163] O accumulators, 32 rows x 256
V_MAX = 176


class FmhaKernel:
    def __init__(self, func: Function, cfg: FmhaConfig) -> None:
        self.func: Function = func
        self.cfg: FmhaConfig = cfg
        self.I: CDNA4 = CDNA4(func)
        self.s: SRegFile = sregs(96)
        self.v: VRegFile = vregs(208)
        self.a: AccRegFile = accregs(48)
        self.block: str = ""

    def label(self, name: str) -> None:
        self.I.label(name)

    def add64(self, reg: int, value) -> None:
        I, s = self.I, self.s
        I.s_add_u32(s[reg], s[reg], value)
        I.s_addc_u32(s[reg + 1], s[reg + 1], 0)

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
        if size is not None:
            I.s_mov_b32(s[reg + 2], size)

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
        if self.cfg.paged_varlen:
            for reg, offset, n in PAGED_ARGS:
                if n == 2:
                    I.s_load_dwordx2(s[reg:reg + 1], s[0:1], offset)
                else:
                    I.s_load_dword(s[reg], s[0:1], offset)

    def thread_ids(self) -> None:
        I, s, v = self.I, self.s, self.v
        t0, t1, t2 = v[168], v[169], v[170]
        I.v_lshrrev_b32(v[1], 10, v[0])
        I.v_lshrrev_b32(v[2], 10, v[1])
        I.v_and_b32(v[2], 0x3ff, v[2])
        I.v_and_b32(v[1], 0x3ff, v[1])
        I.v_and_b32(v[0], 0x3ff, v[0])
        I.v_lshrrev_b32(v[3], 6, v[0])
        I.v_and_b32(v[0], 63, v[0])
        I.v_readfirstlane_b32(s[S_WAVE], v[3])
        # v182 = (lane % 32) / 4 + lane / 32 * 32
        I.v_and_b32(t0, 31, v[0])
        I.v_lshrrev_b32(t0, 2, t0)
        I.v_lshrrev_b32(t1, 5, v[0])
        I.v_lshlrev_b32(t1, 5, t1)
        I.v_add_u32(v[182], t0, t1)
        # v183 = lane / 32 * 32 + (lane / 8) % 4
        I.v_lshrrev_b32(t0, 5, v[0])
        I.v_lshlrev_b32(t0, 5, t0)
        I.v_lshrrev_b32(t1, 3, v[0])
        I.v_and_b32(t1, 3, t1)
        I.v_add_u32(v[183], t0, t1)
        # v184 = lane / 32 * 16 + (lane % 32) / 8 * 1040 + (lane % 8) * 64: LDS offset of the Q fragment, rows padded
        I.v_lshrrev_b32(t0, 5, v[0])
        I.v_lshlrev_b32(t0, 4, t0)
        I.v_and_b32(t1, 31, v[0])
        I.v_lshrrev_b32(t1, 3, t1)
        I.v_mul_i32_i24(t1, 0x410, t1)
        I.v_and_b32(t2, 7, v[0])
        I.v_lshlrev_b32(t2, 6, t2)
        I.v_add3_u32(v[184], t0, t1, t2)
        I.v_lshrrev_b32(t0, 5, v[0])
        I.v_lshlrev_b32(v[179], 2, t0)                 # first key column of the lane in an S tile
        I.s_mul_i32(s[S_T0], s[S_WAVE], 32)
        I.v_and_b32(v[180], 31, v[0])
        I.v_add_u32(v[180], s[S_T0], v[180])           # query row of the lane in the tile

    def lds_addresses(self) -> None:
        I, s, v = self.I, self.s, self.v
        t0, t1 = v[168], v[169]
        # Q fragment of the wave: (wave / 2) * 0x4100 + (wave % 2) * 512
        I.s_lshr_b32(s[S_T0], s[S_WAVE], 1)
        I.s_mul_i32(s[S_T0], s[S_T0], 0x4100)
        I.s_add_u32(s[S_T0], s[S_T0], 0)
        I.s_and_b32(s[S_T1], s[S_WAVE], 1)
        I.s_lshl_b32(s[S_T1], s[S_T1], 9)
        I.s_add_u32(s[S_T0], s[S_T1], s[S_T0])
        I.v_add_u32(v[189], s[S_T0], v[184])
        I.v_add_u32(v[202], 0x10400, v[184])          # K fragment, K at 0x10400
        # V fragment, V at 0x18600
        I.v_and_b32(t0, 7, v[0])
        I.v_lshrrev_b32(t0, 1, t0)
        I.v_lshrrev_b32(t1, 5, v[0])
        I.v_lshlrev_b32(t1, 2, t1)
        I.v_add_u32(t0, t0, t1)
        I.v_lshlrev_b32(v[203], 7, t0)
        I.v_lshrrev_b32(t0, 4, v[0])
        I.v_and_b32(t0, 1, t0)
        I.v_lshlrev_b32(t0, 4, t0)
        I.v_and_b32(t1, 1, v[0])
        I.v_lshlrev_b32(t1, 3, t1)
        I.v_add_u32(t0, t0, t1)
        I.v_add_u32(v[203], t0, v[203])
        I.v_and_b32(t0, 15, v[0])
        I.v_lshrrev_b32(t0, 3, t0)
        I.v_mul_i32_i24(t0, 0x820, t0)
        I.v_add_u32(v[203], t0, v[203])
        I.v_add_u32(v[203], 0x18600, v[203])
        I.s_mul_i32(s[71], s[S_WAVE], 0x410)          # K store base of the wave
        I.s_add_u32(s[71], 0x10400, s[71])
        I.s_and_b32(s[S_T1], s[S_WAVE], 3)            # V store base
        I.s_mul_i32(s[S_T1], s[S_T1], 0x1040)
        I.s_add_u32(s[72], 0x18600, s[S_T1])
        I.v_mov_b32(v[181], 0xff800000)               # -inf

    def scales(self) -> None:
        """Per-tensor descales, softmax scale * q descale * k descale (and * log2(e))"""
        I, s, v = self.I, self.s, self.v
        I.s_waitcnt(lgkmcnt(0))
        if self.cfg.paged_varlen: # s84, s85 = kv_indptr[batch], kv_indptr[batch + 1]
            I.s_mul_i32(s[S_T0], s[S_BATCH], 4)
            I.s_and_b32(s[S_KV_INDPTR + 1], s[S_KV_INDPTR + 1], 0xffff)
            I.s_and_b32(s[S_PAGES + 1], s[S_PAGES + 1], 0xffff)
            I.s_add_u32(s[S_KV_INDPTR], s[S_T0], s[S_KV_INDPTR])
            I.s_addc_u32(s[S_KV_INDPTR + 1], 0, s[S_KV_INDPTR + 1])
            I.s_load_dword(s[S_V_BASE], s[S_KV_INDPTR:S_KV_INDPTR + 1], 0)
            I.s_load_dword(s[S_V_BASE + 1], s[S_KV_INDPTR:S_KV_INDPTR + 1], 4)
        for ptr, val in ((S_Q_DESCALE, S_Q_SCALE), (S_K_DESCALE, S_K_SCALE), (S_V_DESCALE, S_V_SCALE)):
            I.s_and_b32(s[ptr + 1], s[ptr + 1], 0xffff)
            I.s_load_dword(s[val], s[ptr:ptr + 1], 0)
        I.v_mov_b32(v[206], s[S_K_SEQS])
        I.v_mov_b32(v[207], s[S_V_SEQS])
        I.s_mov_b32(s[40], 0)
        I.s_mov_b32(s[41], 0x100)
        I.s_mov_b32(s[42], 0)
        I.s_mov_b32(s[44], 0)
        I.s_mov_b32(s[45], 0x100)
        I.s_mov_b32(s[46], 0)
        I.s_mov_b32(s[48], -1)
        I.s_mov_b32(s[49], 0)
        I.s_mov_b32(s[51], 1)
        I.s_mul_i32(s[S_ROW0], s[S_TILE], 0x100)
        I.s_mov_b32(s[S_KV_END], s[S_KV_LEN])
        I.s_mov_b32(s[47], s[S_KV_LEN])
        I.s_waitcnt(lgkmcnt(0))
        if self.cfg.paged_varlen:
            self.varlen_batch()
        I.v_mov_b32(v[168], s[S_SCALE])
        I.v_mul_f32(v[168], s[S_Q_SCALE], v[168])
        I.v_mul_f32_e64(v[168], v[168], s[S_K_SCALE])
        I.v_mul_f32(v[169], 0x3fb8aa3b, v[168])
        I.v_readfirstlane_b32(s[S_SCALE], v[168])
        I.v_readfirstlane_b32(s[S_SCALE_LOG2E], v[169])
        I.s_mov_b32(s[S_SCALE_LOG2E + 1], s[S_SCALE_LOG2E])

    def varlen_batch(self) -> None:
        """Page table of the batch, its query rows and its KV length. Exit if the tile is past the query rows"""
        I, s = self.I, self.s
        t0 = s[S_T0]
        I.s_sub_u32(t0, s[S_V_BASE + 1], s[S_V_BASE])
        I.s_lshl_b32(t0, t0, 2)
        I.s_mov_b32(s[S_PAGES + 2], t0)
        I.s_mov_b32(s[S_PAGES + 3], 0x20000)
        I.s_or_b32(s[S_PAGES + 1], s[S_PAGES + 1], 0)
        I.s_lshl_b32(t0, s[S_V_BASE], 2)
        I.s_add_u32(s[S_PAGES], t0, s[S_PAGES])
        I.s_addc_u32(s[S_PAGES + 1], 0, s[S_PAGES + 1])
        I.s_lshl_b32(t0, s[S_BATCH], 2)
        I.s_and_b32(s[S_CU_SEQLENS_Q + 1], s[S_CU_SEQLENS_Q + 1], 0xffff)
        self.add64(S_CU_SEQLENS_Q, t0)
        I.s_load_dword(s[S_V_BASE], s[S_CU_SEQLENS_Q:S_CU_SEQLENS_Q + 1], 0)
        I.s_load_dword(s[S_V_BASE + 1], s[S_CU_SEQLENS_Q:S_CU_SEQLENS_Q + 1], 4)
        I.s_and_b32(s[S_K_BASE + 1], s[S_K_BASE + 1], 0xffff)
        self.add64(S_K_BASE, t0)
        I.s_load_dword(s[S_KV_LEN], s[S_K_BASE:S_K_BASE + 1], 0)
        I.s_waitcnt(lgkmcnt(0))
        I.s_sub_u32(s[S_Q_LEN], s[S_V_BASE + 1], s[S_V_BASE])
        I.s_mov_b32(s[S_KV_END], s[S_KV_LEN])
        I.s_mov_b32(s[47], s[S_KV_LEN])
        I.s_mul_i32(t0, s[S_TILE], 0x100)
        I.s_cmp_lt_u32(t0, s[S_Q_LEN])
        I.s_cbranch_scc1("tile_valid")
        I.s_endpgm()
        self.label("tile_valid")

    def wave_rows(self, dst, rows: int, half: int) -> None:
        """dst = (wave / 2) * rows + (wave % 2) * half"""
        I, s = self.I, self.s
        I.s_lshr_b32(dst, s[S_WAVE], 1)
        I.s_lshl_b32(dst, dst, rows.bit_length() - 1)
        I.s_and_b32(s[S_T1], s[S_WAVE], 1)
        I.s_lshl_b32(s[S_T1], s[S_T1], half.bit_length() - 1)
        I.s_add_u32(dst, dst, s[S_T1])

    def tile_setup(self) -> None:
        """Base addresses of the batch and head, buffer descriptors, per-lane addresses, first query tile"""
        I, s, v = self.I, self.s, self.v
        t0, t1 = s[S_T0], s[S_T1]
        paged: bool = self.cfg.paged_varlen
        # gqa -> log2(gqa)
        I.s_mov_b32(t0, 0)
        for i, n in enumerate((2, 4, 8, 16)):
            I.s_cmp_ge_u32(s[S_GQA], n)
            I.s_cselect_b32(t1, 1, 0)
            I.s_add_u32(s[S_GQA] if i == 3 else t0, t0, t1)
        # K, V + batch * Bs + kv head * Hs
        for reg, hs, bs in ((S_K, 52, 53), (S_V, 54, 55)):
            if not paged:
                I.s_mul_i32(t0, s[S_BATCH], s[bs])
            I.s_lshr_b32(t1, s[S_HEAD], s[S_GQA])
            I.s_mul_i32(t1, t1, s[hs])
            if not paged:
                self.add64(reg, t0)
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
        if paged: # LSE + head * lse_Hs + first query row * 4, Q and O + first query row * stride
            I.s_mul_i32(t0, s[S_HEAD], s[S_LSE_HS])
            I.s_lshl_b32(t1, s[S_V_BASE], 2)
            I.s_add_u32(t0, t0, t1)
            self.add64(S_LSE, t0)
            for reg, stride in ((S_Q, S_Q_SEQS), (S_O, S_O_SEQS)):
                I.s_mul_i32(t0, s[S_V_BASE], s[stride])
                self.add64(reg, t0)
        else: # LSE + (batch * heads + head) * lse_Hs
            I.s_mul_i32(t0, s[S_Q_HEADS], s[S_LSE_HS])
            I.s_mul_i32(t0, s[S_BATCH], t0)
            I.s_mul_i32(t1, s[S_HEAD], s[S_LSE_HS])
            I.s_add_u32(t0, t0, t1)
            self.add64(S_LSE, t0)
        self.srd(S_Q, s[S_Q_TS])
        self.srd(S_K, (s[S_KV_LEN], s[S_K_SEQS]))
        self.srd(S_V, (s[S_KV_LEN], s[S_V_SEQS]))
        self.srd(S_O, (0x100, s[S_O_SEQS]))
        self.srd(S_LSE, None)
        I.s_lshl_b32(t0, s[S_Q_LEN], 2)                # no LSE: empty buffer, the stores are dropped
        I.s_cmp_eq_u32(s[S_LSE_FLAG], 0)
        I.s_cselect_b32(t0, 0, t0)
        I.s_mov_b32(s[S_LSE + 2], t0)
        if paged: # K and V: one page per descriptor, the base moves from page to page
            I.s_mov_b32(s[S_K + 2], s[S_K_PAGE])
            I.s_mov_b32(s[S_V + 2], s[S_V_PAGE])
            for dst, src in ((S_K_BASE, S_K), (S_V_BASE, S_V)):
                I.s_mov_b32(s[dst], s[src])
                I.s_mov_b32(s[dst + 1], s[src + 1])
        # Q load addresses: rows wave_rows + v182 and 8 rows further
        self.wave_rows(t0, 64, 16)
        I.v_add_u32(v[168], t0, v[182])
        I.v_and_b32(v[169], 3, v[0])
        I.v_lshlrev_b32(v[169], 4, v[169])
        I.v_mul_i32_i24(v[185], s[S_Q_SEQS], v[168])
        I.v_add_u32(v[185], v[185], v[169])
        I.s_lshl_b32(t1, s[S_Q_SEQS], 3)
        I.v_add_u32(v[186], t1, v[185])
        # Q store base (m0) of the wave
        I.s_lshr_b32(t0, s[S_WAVE], 1)
        I.s_mul_i32(t0, t0, 8)
        I.s_and_b32(t1, s[S_WAVE], 1)
        I.s_add_u32(t0, t0, t1)
        I.s_mul_i32(s[70], t0, 0x820)
        # v190: K row offset of the lane (x4)
        self.wave_rows(t0, 16, 8)
        I.v_add_u32(v[190], t0, v[182])
        if not paged:
            I.v_lshlrev_b32(v[190], 2, v[190])
        # v192: V row of the lane, permuted
        I.s_and_b32(t0, s[S_WAVE], 3)
        I.s_lshl_b32(t0, t0, 3)
        I.v_add_u32(v[168], t0, v[183])
        I.v_and_b32(v[169], 1, v[0])
        I.v_lshlrev_b32(v[169], 2, v[169])
        I.v_add_u32(v[192], v[168], v[169])
        I.v_and_b32(v[169], 3, v[192])
        I.v_lshrrev_b32(v[170], 5, v[192])
        I.v_and_b32(v[170], 1, v[170])
        I.v_lshlrev_b32(v[170], 2, v[170])
        I.v_or_b32(v[169], v[169], v[170])
        I.v_lshrrev_b32(v[170], 2, v[192])
        I.v_and_b32(v[170], 7, v[170])
        I.v_lshlrev_b32(v[170], 3, v[170])
        I.v_or_b32(v[192], v[169], v[170])
        if not paged:
            I.v_lshlrev_b32(v[192], 2, v[192])
        # v204: O store offset of the lane
        I.s_lshl_b32(t0, s[S_WAVE], 5)
        I.v_and_b32(v[168], 31, v[0])
        I.v_add_u32_e64(v[168], v[168], t0)
        I.v_lshrrev_b32(v[169], 5, v[0])
        I.v_mul_i32_i24(v[169], 16, v[169])
        I.v_mul_i32_i24(v[170], s[S_O_SEQS], v[168])
        I.v_add_u32(v[204], v[169], v[170])
        I.s_mov_b32(s[52], s[S_Q])
        I.s_mov_b32(s[53], s[S_Q + 1])
        I.s_mov_b32(s[54], s[S_O])
        I.s_mov_b32(s[55], s[S_O + 1])
        # query tile
        I.s_mov_b32(s[S_QT], s[S_TILE])
        I.s_mul_i32(t1, s[S_Q_TS], s[S_QT])
        I.s_add_u32(s[S_Q], s[52], t1)
        I.s_addc_u32(s[S_Q + 1], s[53], 0)
        I.s_mul_i32(t1, 0x100, s[S_QT])
        I.s_mul_i32(t1, t1, s[S_O_SEQS])
        I.s_add_u32(s[S_O], s[54], t1)
        I.s_addc_u32(s[S_O + 1], s[55], 0)
        I.s_mul_i32(s[S_ROW0], s[S_QT], 0x100)
        I.s_mul_i32(t0, s[S_QT], 0x100)
        I.s_sub_u32(t0, s[S_Q_LEN], t0)
        I.s_cmp_le_u32(t0, 0x100)
        I.s_cselect_b32(t0, t0, 0x100)
        I.s_mul_i32(t1, t0, s[S_Q_SEQS])
        I.s_mov_b32(s[S_Q + 2], t1)
        I.s_mul_i32(t1, t0, s[S_O_SEQS])
        I.s_mov_b32(s[S_O + 2], t1)
        for i in range(V_O, V_O + 128, 2):
            I.v_mov_b64(v[i:i + 1], 0)
        I.v_mov_b32(v[V_MAX], 0xff800000)
        I.v_mov_b64(v[172:173], 0)
        I.v_mov_b64(v[174:175], 0)
        I.s_mov_b32(s[S_KV], 0)
        I.s_cmp_lt_i32(s[S_WAVE], 4)
        I.s_cbranch_scc0("path_b")

    # ------------------------------------------------------------------------------------------------ loads
    def q_to_lds(self) -> None:
        """Q tile -> LDS: rows v185 (v187) and v185 + 8 (v188), 4 chunks of 64 bytes, rows padded to 0x410 bytes"""
        I, s, v = self.I, self.s, self.v
        I.v_mov_b32(v[187], v[185])
        I.v_mov_b32(v[188], v[186])
        for c in range(4):
            for r, addr in enumerate((v[187], v[188])):
                I.s_add_u32(m0, s[70], 0x1000 * c + 0x410 * r)
                I.buffer_load_dwordx4(None, addr, s[S_Q:S_Q + 3], 0, offen=1, offset12=64 * c or None, lds=1)

    def page_base(self, dst: int, base: int, page, page_size: int) -> None:
        """s[dst:dst+1] = s[base:base+1] + page * page_size, the page index from the first lane"""
        I, s = self.I, self.s
        I.v_readfirstlane_b32(s[S_T0], page)
        I.s_mul_hi_u32(s[S_T1], s[S_T0], s[page_size])
        I.s_mul_i32(s[S_T0], s[S_T0], s[page_size])
        I.s_add_u32(s[dst], s[base], s[S_T0])
        I.s_addc_u32(s[dst + 1], s[base + 1], s[S_T1])

    def k_address(self, ahead: bool) -> None:
        """v195: offset of the K row v164 of the lane (+ 64 rows ahead). Paged: the K descriptor of the page of the
        next tile (v165 ahead, else v164), the offset in the page stays"""
        I, s, v = self.I, self.s, self.v
        if self.cfg.paged_varlen:
            self.page_base(S_K, S_K_BASE, v[165] if ahead else v[164], S_K_PAGE)
            return
        I.v_mul_i32_i24(v[168], v[164], v[206])
        I.v_add_u32(v[195], v[194], v[168])
        if ahead:
            I.s_mul_i32(s[S_T0], 64, s[S_K_SEQS])
            I.v_add_u32(v[195], s[S_T0], v[195])

    def k_to_lds(self, buf: int, c: int) -> None:
        """chunk c (64 bytes of the head dim) of the K tile -> K buffer buf"""
        I, s, v = self.I, self.s, self.v
        I.s_add_u32(m0, s[71], buf * 0x4100 + 0x1000 * c)
        I.buffer_load_dwordx4(None, v[195], s[S_K:S_K + 3], 0, offen=1, offset12=64 * c or None, lds=1)

    def load_page(self, dst, offset: int) -> None:
        """Paged: dst = page index at byte offset of the page table, v170 = its position"""
        I, s, v = self.I, self.s, self.v
        I.buffer_load_dword(dst, v[170], s[S_PAGES:S_PAGES + 3], 0, offen=1, offset12=offset or None)

    def next_k_rows(self) -> None:
        """v164: row of the next K tile, v191 walks the rows. Paged: v164, v165 = the pages of the next two tiles"""
        I, v = self.I, self.v
        if self.cfg.paged_varlen:
            I.v_add_u32_e64(v[170], v[191], 0)
            self.load_page(v[164], 0)
            self.load_page(v[165], 4)
            I.v_add_u32(v[191], 8, v[191])
            return
        I.v_lshrrev_b32(v[164], 2, v[191])
        I.v_add_u32(v[191], 0x200, v[191])

    def v_addresses(self, rows) -> None:
        """v198, v199: offsets of the V rows of the lane (lanes 0 and 1 of the quad of rows)"""
        I, v = self.I, self.v
        if self.cfg.paged_varlen: # V descriptor of the page, the offset in the page stays
            self.page_base(S_V, S_V_BASE, rows, S_V_PAGE)
            I.v_mul_i32_i24_dpp(v[168], v[192], v[207], quad_perm=(0, 0, 0, 0), row_mask=0xf, bank_mask=0xf)
            I.v_add_u32(v[198], v[197], v[168])
            I.v_mul_i32_i24_dpp(v[169], v[192], v[207], quad_perm=(1, 1, 1, 1), row_mask=0xf, bank_mask=0xf)
            I.v_add_u32(v[199], v[197], v[169])
            return
        I.v_mul_i32_i24_dpp(v[168], rows, v[207], quad_perm=(0, 0, 0, 0), row_mask=0xf, bank_mask=0xf)
        I.v_mul_i32_i24_dpp(v[169], rows, v[207], quad_perm=(1, 1, 1, 1), row_mask=0xf, bank_mask=0xf)
        I.v_add_u32(v[198], v[197], v[168])
        I.v_add_u32(v[199], v[197], v[169])

    def v_to_lds(self, buf: int, r: int, h: int) -> None:
        """half h (128 bytes) of the V rows r (v198 / v199) -> V buffer buf"""
        I, s, v = self.I, self.s, self.v
        I.s_add_u32(m0, s[72], buf * 0x4100 + 0x820 * r + 0x390 * h)
        I.buffer_load_dwordx4(None, v[198 + r], s[S_V:S_V + 3], 0, offen=1, offset12=128 * h or None, lds=1)

    # ------------------------------------------------------------------------------------------------ fragments
    def q_to_registers(self) -> None:
        I, v, a = self.I, self.v, self.a
        for c in range(4):
            for h in range(2):
                I.ds_read_b128(a[8 * c + 4 * h:8 * c + 4 * h + 3], v[189], offset16=4160 * c + 32 * h or None)

    def k_read(self, buf: int, n: int, c: int) -> None:
        """K fragment chunk c of S block n -> a[32:39] (even chunks) or a[40:47]"""
        I, v, a = self.I, self.v, self.a
        r = 32 + 8 * (c % 2)
        for h in range(2):
            I.ds_read_b128(a[r + 4 * h:r + 4 * h + 3], v[202], offset16=buf * 16640 + 512 * n + 4160 * c + 32 * h or None)

    def v_read(self, buf: int, c: int) -> None:
        """V fragment of O block c, transposed -> a[32:39] (even) or a[40:47]"""
        I, v, a = self.I, self.v, self.a
        r = 32 + 8 * (c % 2)
        for i in range(4):
            I.ds_read_b64_tr_b8(a[r + 2 * i:r + 2 * i + 1], v[203], offset16=buf * 16640 + 1040 * (c // 4) + 32 * (c % 4) + 4160 * i or None)

    # ------------------------------------------------------------------------------------------------ math
    def s_gemm(self, buf: int, packets: dict) -> None:
        """S = K @ Q^T: 2 blocks of 32 rows x 32 keys, 4 MFMAs 32x32x64 over the head dim each"""
        I, v, a = self.I, self.v, self.a
        for n in range(2):
            S = v[4 + 16 * n:19 + 16 * n]
            for c in range(4):
                I.s_waitcnt(lgkmcnt(4 if (n, c) == (1, 3) else 2))
                r = 32 + 8 * (c % 2)
                I.v_mfma_f32_32x32x64_f8f6f4(S, a[r:r + 7], a[8 * c:8 * c + 7], S if c else 0)
                for packet in packets.get((n, c), ()):
                    packet()
                if n == 0 or c < 2:
                    self.k_read(buf, n + (c + 2) // 4, (c + 2) % 4)
                else:
                    self.v_read(buf, c - 2)

    def length_mask(self) -> None:
        """S = -inf for the keys past the KV length: key s68 + v179 + column >= v178"""
        I, s, v = self.I, self.s, self.v
        I.v_add_u32(v[168], s[S_KV], v[179])
        for i in range(32):
            I.v_add_u32(v[169], 32 * (i // 16) + 8 * (i % 16 // 4) + i % 4, v[168])
            I.v_cmp_lt_i32(vcc, v[169], v[178])
            I.s_nop(0)
            I.v_cndmask_b32(v[4 + i], v[181], v[4 + i], vcc)

    def softmax(self, path_a: bool, masked: bool) -> None:
        """Online softmax of 32 rows x 64 keys. exp2 with the bit trick, unless the max grew so much that the error
        would matter (then exact). O is rescaled only if the max changed."""
        I, s, v = self.I, self.s, self.v
        t0, t1, t2, t3 = v[168], v[169], v[170], v[171]
        m_new, m, total, f = v[177], v[V_MAX], v[174], v[172]
        I.v_mov_b32(m_new, m if masked else v[181])
        for i in range(4, 36, 2):
            I.v_max3_f32(m_new, v[i], v[i + 1], m_new)
        I.v_mov_b32(t0, m_new)
        I.s_nop(1)
        I.s_nop(0)
        I.v_permlane32_swap_b32(t0, m_new)
        I.v_max_f32(m_new, m_new, t0)
        if masked: # exact exp2. A row without visible keys: max 0 instead of -inf
            I.v_cmp_eq_u32_e64(s[S_T0:S_T1], v[181], m_new)
            I.s_nop(0)
            I.v_cndmask_b32_e64(m_new, m_new, 0, s[S_T0:S_T1])
            I.v_mul_f32_e64(t0, neg(s[S_SCALE_LOG2E]), m_new)
            I.v_mov_b32(t1, t0)
            self.exact_exp()
        else:
            self.bailout_exp()
        self.rescale(path_a)

    def exact_exp(self) -> None:
        I, s, v = self.I, self.s, self.v
        for i in range(4, 36):
            I.v_fma_f32(v[i], v[i], s[S_SCALE_LOG2E], v[168])
        for i in range(4, 36):
            I.v_exp_f32(v[i], v[i])

    def bailout_exp(self) -> None:
        I, s, v = self.I, self.s, self.v
        t0, t1, t2, t3 = v[168], v[169], v[170], v[171]
        m_new, m, total = v[177], v[V_MAX], v[174]
        # exact exp2 if (m_new - m) * c - log2(sum) - 0.5 > -4 in any lane
        I.v_sub_f32(t0, m_new, m)
        I.v_mul_f32(t0, s[S_SCALE_LOG2E], t0)
        I.v_log_f32(t1, total)
        I.s_nop(0)
        I.v_add_f32(t1, 0.5, t1)
        I.v_sub_f32(t0, t0, t1)
        I.v_cmp_gt_f32_e64(s[S_T0:S_T1], t0, FConst.FOUR_NEG)
        I.v_max_f32(m_new, m_new, m)
        I.v_mul_f32_e64(t0, neg(s[S_SCALE_LOG2E]), m_new)
        I.v_mov_b32(t1, t0)
        I.s_cmp_lg_u64(s[S_T0:S_T1], 0)
        I.s_cbranch_scc1(self.unique("exact_exp"))
        I.v_mov_b32(t2, 0x4b000000)
        I.v_mov_b32(t3, 0x4e7de250)
        I.v_mul_f32(t1, s[S_SCALE_LOG2E], t2)
        I.v_fma_f32(t0, t0, t2, t3)
        for i in range(4, 36):
            I.v_fma_f32(v[i], v[i], t1, t0)
        for i in range(4, 36):
            I.v_cvt_u32_f32(v[i], v[i])
        I.s_branch(self.unique("exp_done"))
        self.label(self.unique("exact_exp"))
        self.exact_exp()
        self.label(self.unique("exp_done"))

    def rescale(self, path_a: bool) -> None:
        """O and row sum * exp2((m_old - m_new) * c), skipped if no row max changed; P -> fp8"""
        I, s, v = self.I, self.s, self.v
        t0, t1, t2, t3 = v[168], v[169], v[170], v[171]
        m_new, m, total, f = v[177], v[V_MAX], v[174], v[172]
        I.v_sub_f32(f, m, m_new)
        I.v_cmp_eq_u32_e64(s[S_T0:S_T1], v[181], m)
        I.s_nop(0)
        I.v_cndmask_b32_e64(f, f, 0, s[S_T0:S_T1])
        I.v_mov_b32(m, m_new)
        I.v_mul_f32(f, s[S_SCALE_LOG2E], f)
        I.v_exp_f32(f, f)
        I.s_nop(0)
        I.v_mul_f32(total, f, total)
        for j in range(4):
            I.v_add_f32(v[168 + j], v[4 + j], v[8 + j])
        for i in range(12, 36, 4):
            for j in range(4):
                I.v_add_f32(v[168 + j], v[i + j], v[168 + j])
        I.v_add_f32(t0, t0, t1)
        I.v_add_f32(t2, t2, t3)
        I.v_add_f32(t0, t0, t2)
        if not path_a: # waves 4-7: the V tile is in LDS
            I.s_waitcnt(vmcnt(0))
            I.s_barrier()
        I.v_add_f32(total, total, t0)
        I.v_mov_b32(v[173], f)
        I.v_cmp_neq_f32_e64(s[S_T0:S_T1], FConst.ONE, f)
        I.s_cmp_lg_u64(s[S_T0:S_T1], 0)
        I.s_cbranch_scc0(self.unique("no_rescale"))
        for i in range(V_O, V_O + 128, 2):
            I.v_pk_mul_f32(v[i:i + 1], v[172:173], v[i:i + 1])
        self.label(self.unique("no_rescale"))
        for i in range(8):
            I.v_cvt_pk_fp8_f32(v[4 + i], v[4 + 4 * i], v[5 + 4 * i])
            I.v_cvt_pk_fp8_f32(v[4 + i], v[6 + 4 * i], v[7 + 4 * i], op_sel=[0, 0, 1])

    def pv_gemm(self, buf: int) -> None:
        """O += P @ V: 8 blocks of 32 columns, one MFMA 32x32x64 over the 64 keys each. The last reads fetch the K
        fragments of the next tile"""
        I, v, a = self.I, self.v, self.a
        for j in range(8):
            if j:
                I.s_waitcnt(lgkmcnt(6 if j == 7 else 8))
            r = 32 + 8 * (j % 2)
            O = v[V_O + 16 * j:V_O + 16 * j + 15]
            I.v_mfma_f32_32x32x64_f8f6f4(O, a[r:r + 7], v[4:11], O)
            if j < 6:
                self.v_read(buf, j + 2)
            else:
                self.k_read(1 - buf, 0, j - 6)

    # ------------------------------------------------------------------------------------------------ loops
    def unique(self, name: str) -> str:
        return f"{name}_{self.block}"

    def loop_head(self, path: str, buf: int, masked: bool) -> None:
        I, s = self.I, self.s
        self.block = f"{path}{'_masked' if masked else ''}_{buf}"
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
        I.s_addk_i32(s[S_KV], 0x40)
        if buf:
            I.s_branch(f"masked_{path}" if masked else f"loop_{path}")
        elif not masked:
            I.s_cmp_lt_i32(s[S_KV], s[S_KV_FULL])
            I.s_cbranch_scc0(f"masked_{path}_pong")

    def loop_body_a(self, buf: int, masked: bool) -> None:
        """One KV tile of waves 0-3: S, softmax, P @ V, while loading the next K tile into the other buffer"""
        I = self.I
        self.loop_head("a", buf, masked)
        packets: dict = {(0, 0): [partial(self.k_address, buf == 0)]}
        for i, key in enumerate(((0, 1), (0, 2), (0, 3), (1, 0))):
            packets[key] = [partial(self.k_to_lds, 1 - buf, i)]
        packets[(1, 1)] = ([self.next_k_rows] if buf == 0 else []) + [I.s_barrier]
        self.s_gemm(buf, packets)
        I.s_barrier()
        I.s_setprio(0)
        I.s_barrier()
        if masked:
            self.length_mask()
        I.s_barrier()
        self.softmax(True, masked)
        I.s_barrier()
        I.s_barrier()
        if self.cfg.paged_varlen: # the page indices
            I.s_waitcnt(vmcnt(0))
        I.s_waitcnt(vmcnt(0))
        I.s_waitcnt(lgkmcnt(8))
        I.s_setprio(1)
        I.s_barrier()
        self.pv_gemm(buf)
        self.loop_tail("a", buf, masked)

    def next_v_rows(self, step: int) -> None:
        I, v = self.I, self.v
        if self.cfg.paged_varlen:
            I.v_add_u32_e64(v[170], v[193], 0)
            self.load_page(v[165 + step], 4 * step)
            if step:
                I.v_add_u32(v[193], 8, v[193])
            return
        if step == 0:
            I.v_lshrrev_b32(v[165], 2, v[193])
        else:
            I.v_add_u32(v[168], 0x100, v[193])
            I.v_lshrrev_b32(v[166], 2, v[168])
            I.v_add_u32(v[193], 0x200, v[193])

    def loop_body_b(self, buf: int, masked: bool) -> None:
        """One KV tile of waves 4-7: S, softmax, P @ V, while loading the next V tile into the other buffer"""
        I, v = self.I, self.v
        self.loop_head("b", buf, masked)
        packets: dict = {(0, 0): [partial(self.v_addresses, v[166] if buf == 0 else v[165])]}
        for (r, h), key in zip(((0, 0), (0, 1), (1, 0), (1, 1)), ((0, 1), (0, 2), (0, 3), (1, 0))):
            packets[key] = [partial(self.v_to_lds, 1 - buf, r, h)]
        if buf == 0:
            packets[(1, 1)] = [partial(self.next_v_rows, 0)]
            packets[(1, 2)] = [partial(self.next_v_rows, 1)]
        self.s_gemm(buf, packets)
        I.s_barrier()
        I.s_setprio(0)
        I.s_barrier()
        if masked:
            self.length_mask()
        I.s_barrier()
        self.softmax(False, masked)
        I.s_barrier()
        I.s_barrier()
        if self.cfg.paged_varlen: # the page indices
            I.s_waitcnt(vmcnt(0))
        I.s_waitcnt(lgkmcnt(8))
        I.s_setprio(1)
        I.s_barrier()
        self.pv_gemm(buf)
        self.loop_tail("b", buf, masked)

    # ------------------------------------------------------------------------------------------------ epilogue
    def epilogue(self) -> None:
        """Row sum of both halves of the wave, LSE = m * scale + ln(sum), O / sum * V descale -> bf16 -> O"""
        I, s, v = self.I, self.s, self.v
        total = v[174]
        self.label("end_a")
        for _ in range(4): # waves 0-3 pass the barriers waves 4-7 have more in their setup
            I.s_barrier()
        self.label("end_b")
        I.v_mov_b32(v[168], total)
        I.s_nop(1)
        I.v_permlane32_swap_b32(v[168], total)
        I.v_add_f32(total, total, v[168])
        I.s_cmp_eq_u32(s[S_LSE_FLAG], 0)
        I.s_cbranch_scc1("no_lse")
        I.v_mul_f32_e64(v[170], v[V_MAX], s[S_SCALE])
        I.v_log_f32(v[169], total)
        I.s_nop(1)
        I.v_mul_f32(v[169], 0x3f317218, v[169])        # ln(2)
        I.v_add_f32(v[169], v[170], v[169])
        I.s_lshl_b32(s[S_T0], s[S_WAVE], 5)
        I.v_and_b32(v[168], 31, v[0])
        I.v_add_u32(v[168], s[S_T0], v[168])
        I.v_add_u32(v[168], s[S_ROW0], v[168])
        I.v_lshlrev_b32(v[168], 2, v[168])
        I.buffer_store_dword(v[169], v[168], s[S_LSE:S_LSE + 3], 0, offen=1)
        self.label("no_lse")
        I.v_rcp_f32(v[170], total)
        I.v_cmp_eq_u32_e64(s[S_T0:S_T1], 0, total)
        I.s_nop(0)
        I.v_cndmask_b32_e64(v[170], v[170], 0, s[S_T0:S_T1])
        I.v_mul_f32(v[170], s[S_V_SCALE], v[170])
        I.v_mov_b32(v[171], v[170])
        for i in range(V_O, V_O + 128, 2):
            I.v_pk_mul_f32(v[i:i + 1], v[i:i + 1], v[170:171])
        for o in range(8):
            d = V_O + 8 * o
            for p in range(8):
                I.v_cvt_pk_bf16_f32(v[d + p], v[V_O + 16 * o + 2 * p], v[V_O + 16 * o + 2 * p + 1])
            for x, y in ((0, 2), (1, 3), (4, 6), (5, 7)): # rows of the two halves of the wave -> 16 byte stores
                I.v_permlane32_swap_b32(v[d + x], v[d + y])
            for j in range(2):
                I.v_add_u32(v[168], 64 * o + 32 * j, v[205])
                I.buffer_store_dwordx4(v[d + 4 * j:d + 4 * j + 3], v[168], s[S_O:S_O + 3], 0, offen=1)
        I.s_waitcnt(vmcnt(0) & expcnt(0) & lgkmcnt(0))
        I.s_endpgm()

    # ------------------------------------------------------------------------------------------------ path setup
    def path_setup(self, path_a: bool) -> None:
        I, s, v = self.I, self.s, self.v
        if not path_a:
            self.label("path_b")
        I.s_setprio(1 if path_a else 0)
        paged: bool = self.cfg.paged_varlen
        if paged:
            I.v_mov_b32(v[191] if path_a else v[193], 0)
        else:
            I.s_lshl_b32(s[S_T0], s[42], 2)
            I.v_add_u32(*((v[191], s[S_T0], v[190]) if path_a else (v[193], s[S_T0], v[192])))
        if path_a:
            self.next_k_rows()
        else:
            self.next_v_rows(0)
            self.next_v_rows(1)
        self.q_to_lds()
        I.v_mov_b32(v[178], s[S_KV_END])
        I.s_and_b32(s[S_KV_FULL], s[S_KV_END], 0xffffff80)
        I.v_mov_b32(v[205], v[204])
        if path_a:
            I.v_and_b32(v[168], 3, v[0])
            I.v_lshlrev_b32(v[194], 4, v[168])
            if paged:
                I.v_mul_i32_i24(v[168], v[190], v[206])
                I.v_add_u32(v[195], v[194], v[168])
                I.s_waitcnt(vmcnt(0))
                self.k_address(False)
            else:
                I.s_waitcnt(vmcnt(0))
                self.k_address(False)
            for c in range(4):
                self.k_to_lds(0, c)
            I.s_waitcnt(vmcnt(0))
            I.s_barrier()
            self.q_to_registers()
            I.s_waitcnt(vmcnt(0))
            I.s_barrier()
        else:
            I.v_and_b32(v[168], 7, v[0])
            I.v_lshlrev_b32(v[197], 4, v[168])
            I.s_waitcnt(vmcnt(0))
            self.v_addresses(v[165])
            for r in range(2):
                for h in range(2):
                    self.v_to_lds(0, r, h)
            I.s_waitcnt(vmcnt(4))
            I.s_barrier()
            self.q_to_registers()
            I.s_barrier()
            I.s_waitcnt(vmcnt(0))
            for _ in range(4):
                I.s_barrier()
            I.s_setprio(1)
        for c in range(2):
            self.k_read(0, 0, c)

    def build(self) -> None:
        self.load_arguments()
        self.thread_ids()
        self.lds_addresses()
        self.scales()
        self.tile_setup()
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


@kernel(workgroup_size=512, lds_size=160 * 1024, enable_tid=VGprWorkItemID.X, enable_bid=SGprWorkGroupID.X | SGprWorkGroupID.Y | SGprWorkGroupID.Z)
def fmha_fwd_hd256_fp8(func: Function, cfg: FmhaConfig) -> None:
    add_fmha_args(func, cfg.paged_varlen)
    FmhaKernel(func, cfg).build()


def generate(cfg: FmhaConfig, file: KernelFile | None = None) -> KernelFile:
    knlfile: KernelFile = fmha_fwd_hd256_fp8(file, cfg.entrypoint(), cfg)
    set_fmha_kernel_descriptor(knlfile.kernels[cfg.entrypoint()])
    return knlfile
