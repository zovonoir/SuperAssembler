# Copyright Advanced Micro Devices, Inc.
# SPDX-License-Identifier: MIT

"""Kernel ABI of the aiter gfx942 (MI308) FP8 hd128 causal batch-prefill MHA assembly kernels of aiter PR 3757
(csrc/py_itfs_cu/asm_mha_batch_prefill.cu, struct qkptph_kernargs).

aiter launches these kernels with a 768 byte argument buffer. Every pointer and every 32 bit value sits in its own 16
byte slot, the rest of the slot is padding. Several slots keep the names of the fmha_v3 forward kernels they come from,
but carry paged-KV values; the comments give the meaning aiter gives them.
"""

from superasm.amdhsa import AddressSpaceV3, ValueKindV3
from superasm.function import Function

# (name, is a pointer). Every entry occupies 16 bytes of the argument buffer
MHA_ARGS: list[tuple[str, bool]] = [
    ("ptr_o", True),            # bf16 output
    ("ptr_q", True),            # fp8 Q, packed by cu_seqlens_q
    ("ptr_k", True),            # fp8 paged K cache
    ("ptr_v", True),            # fp8 paged V cache
    ("ptr_lse", True),
    ("scalar", False),          # float softmax scale
    ("s_seq_len", False),
    ("s_Seqs", False),          # Q strides in bytes
    ("s_Ts", False),
    ("s_Hs", False),
    ("s_Bs", False),
    ("s_gqa", False),           # query heads per KV head
    ("s_k_Seqs", False),
    ("s_k_Hs", False),
    ("s_k_Bs", False),
    ("s_opt", False),
    ("s_lse", False),
    ("s_kv_seq_len", False),
    ("s_qk_head_dim", False),
    ("s_v_head_dim", False),
    ("s_q_head_num", False),
    ("s_v_Seqs", False),
    ("s_v_Hs", False),
    ("s_v_Bs", False),
    ("s_o_Seqs", False),
    ("s_o_Hs", False),
    ("s_o_Bs", False),
    ("ptr_qseq", True),         # kv_page_indices
    ("ptr_kseq", True),         # kv_indptr
    ("s_lse_Hs", False),        # num_total_pages: bound of the paged buffer descriptors
    ("ptr_qseq_padding", True), # K page stride in bytes, passed as a 64 bit value
    ("ptr_kseq_padding", True), # V page stride in bytes
    ("ptr_q_descale", True),
    ("ptr_k_descale", True),
    ("ptr_v_descale", True),
    ("s_descale_q_Bs", False),  # q descale stride per token
    ("s_descale_q_Hs", False),  # per head
    ("s_descale_k_Bs", False),  # k descale stride per page
    ("s_descale_k_Hs", False),  # per token
    ("s_descale_v_Bs", False),
    ("s_descale_v_Hs", False),  # per head
    ("ptr_p_scale", True),
    ("s_p_scale_Bs", False),
    ("s_p_scale_Hs", False),    # per head
    ("s_sched_groups", False),  # work-group snake bins: CU count / head count
    ("s_descale_k_head_stride", False), # k descale stride per KV head
    ("ptr_cu_seqlens_q", True), # [batch + 1] start of the sequences in Q
    ("ptr_seqlens_kvcache", True), # [batch] KV length
]

KERNARG_SIZE: int = 16 * len(MHA_ARGS) # 768
WRITTEN: tuple[str, ...] = ("ptr_o", "ptr_lse")


def add_mha_args(func: Function) -> None:
    add_args(func, MHA_ARGS)


def add_args(func: Function, args: list[tuple[str, bool]]) -> None:
    """Adds the argument metadata in the layout of the shipped code objects: an 8 byte pointer + 8 bytes 'pad',
    or a 4 byte value + three 4 byte 'pad'"""
    for name, is_ptr in args:
        if is_ptr:
            func.add_arg(name=name, kind=ValueKindV3.GlobalBuffer, size=8, address_space=AddressSpaceV3.Global, is_const=name not in WRITTEN)
            func.add_arg(name="pad", kind=ValueKindV3.ByValue, size=8)
        else:
            func.add_arg(name=name, kind=ValueKindV3.ByValue, size=4)
            for _ in range(3):
                func.add_arg(name="pad", kind=ValueKindV3.ByValue, size=4)


def set_mha_kernel_descriptor(func: Function, vgprs: int) -> None:
    """Kernel descriptor fields of the shipped code objects that PyISA does not derive from the code: no AccVGPRs
    (accum_offset = all VGPRs), fp32 denormals flushed, IEEE mode and DX10 clamp off."""
    desc = func.codeobject["amdhsa_kernel"]
    desc["amdhsa_next_free_vgpr"] = vgprs
    desc["amdhsa_accum_offset"] = vgprs
    desc["amdhsa_next_free_sgpr"] = 102 # s0..s101. The assembler adds VCC and XNACK_MASK for the granulated count (13)
    desc["amdhsa_float_denorm_mode_32"] = 0
    desc["amdhsa_float_denorm_mode_16_64"] = 3
    desc["amdhsa_dx10_clamp"] = 0
    desc["amdhsa_ieee_mode"] = 0
