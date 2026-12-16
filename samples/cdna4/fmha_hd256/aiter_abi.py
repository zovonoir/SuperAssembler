# Copyright Advanced Micro Devices, Inc.
# SPDX-License-Identifier: MIT

"""Kernel ABI of the aiter gfx950 fmha_v3 forward assembly kernels with FP8 hd256 (csrc/cpp_itfs/mha_fwd.cu,
csrc/cpp_itfs/mha_fwd_batch_prefill.cu).

aiter launches them with the fmha_v3 forward argument buffer: every pointer and every 32 bit value in its own 16 byte
slot. The first 41 slots (656 bytes) are those of the batch-prefill kernels of PR 3757 (samples/cdna3/mha), the paged
varlen kernels of PR 4971 add cu_seqlens_q and seqlens_kvcache (688 bytes).
"""

from samples.cdna3.mha.aiter_abi import MHA_ARGS, add_args
from superasm.function import Function

FMHA_ARGS: list[tuple[str, bool]] = MHA_ARGS[:MHA_ARGS.index(("ptr_p_scale", True))]
PAGED_VARLEN_ARGS: list[tuple[str, bool]] = FMHA_ARGS + [("ptr_cu_seqlens_q", True), ("ptr_seqlens_kvcache", True)]


def add_fmha_args(func: Function, paged_varlen: bool = False) -> None:
    add_args(func, PAGED_VARLEN_ARGS if paged_varlen else FMHA_ARGS)


def set_fmha_kernel_descriptor(func: Function) -> None:
    """Kernel descriptor fields of the shipped code objects that PyISA does not derive from the code: 208 VGPRs + 48
    AccVGPRs, 96 SGPRs, fp32 denormals flushed, IEEE mode and DX10 clamp off."""
    desc = func.codeobject["amdhsa_kernel"]
    desc["amdhsa_next_free_vgpr"] = 256
    desc["amdhsa_accum_offset"] = 208
    desc["amdhsa_next_free_sgpr"] = 96
    desc["amdhsa_float_denorm_mode_32"] = 0
    desc["amdhsa_float_denorm_mode_16_64"] = 3
    desc["amdhsa_dx10_clamp"] = 0
    desc["amdhsa_ieee_mode"] = 0
