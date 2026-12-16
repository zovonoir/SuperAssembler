# Copyright Advanced Micro Devices, Inc.
# SPDX-License-Identifier: MIT

"""Kernel ABI of the aiter 1-stage FP8 block-scale fused-MoE assembly kernels (csrc/py_itfs_cu/asm_fmoe.cu).

aiter launches these kernels with a 480 byte argument buffer (HIP_LAUNCH_PARAM_BUFFER_POINTER). Every pointer and every
32 bit value sits in its own 16 byte slot, the rest of the slot is padding. The metadata names below are the ones of the
code objects shipped in aiter/hsa/gfx950/fmoe.
"""

from superasm.amdhsa import AddressSpaceV3, ValueKindV3
from superasm.function import Function

# (name, is a pointer). Every entry occupies 16 bytes of the argument buffer
FMOE_ARGS: list[tuple[str, bool]] = [
    ("O", True),    # bf16 output [token][dim], accumulated with atomics
    ("X", True),    # fp8 input tokens [token][dim]
    ("G", True),    # fp8 gate and up weights [expert][2 * inter_dim][dim], up = rows inter_dim.., shuffled (16, 16)
    ("U", True),    # named U in the metadata, but aiter passes ptr_XC = num_valid_ids: [0] valid sorted rows, [1] tokens
    ("D", True),    # fp8 down weights [expert][dim][inter_dim], shuffled (16, 16)
    ("XQ", True),   # fp32 scales of X, per token and 128 columns
    ("GQ", True),   # fp32 block scales of gate and up, 128x128 (aiter: ptr_GUQ)
    ("DQ", True),   # fp32 block scales of D, 128x128
    ("SMQ", True),  # smooth-quant scales, not used by the block-scale kernels
    ("STP", True),  # sorted token ids (moe_sorting)
    ("SW", True),   # sorted topk weights
    ("SEP", True),  # sorted expert ids
    ("dim", False),
    ("hdim", False),   # inter_dim
    ("batch", False),  # token count, not read by the kernel
    ("eprt", False),   # expert count, not read by the kernel
    ("Xs", False),     # strides in bytes
    ("GUs", False),
    ("Ds", False),
    ("Os", False),
    ("eGUs", False),   # strides between experts
    ("eDs", False),
    ("eGUQs", False),
    ("eDQs", False),
    ("eSMQs", False),
    ("topk", False),
    ("_s_total_tgs", False), # persistent launch: number of work-groups
    ("_s_deno_tgs", False),  # persistent launch: column tiles (inter_dim / 256)
    ("a2", True),   # past the end of aiter's argument struct (448 bytes), the kernel does not read them
    ("a2q", True),
]

KERNARG_SIZE: int = 16 * len(FMOE_ARGS) # 480


def add_fmoe_args(func: Function) -> None:
    """Adds the argument metadata in the layout of the shipped code objects: an 8 byte pointer + 8 bytes 'pad',
    or a 4 byte value + three 4 byte 'pad'"""
    for name, is_ptr in FMOE_ARGS:
        if is_ptr:
            func.add_arg(name=name, kind=ValueKindV3.GlobalBuffer, size=8, address_space=AddressSpaceV3.Global, is_const=name != "O")
            func.add_arg(name="pad", kind=ValueKindV3.ByValue, size=8)
        else:
            func.add_arg(name=name, kind=ValueKindV3.ByValue, size=4)
            for _ in range(3):
                func.add_arg(name="pad", kind=ValueKindV3.ByValue, size=4)


def set_fmoe_kernel_descriptor(func: Function) -> None:
    """Kernel descriptor fields of the shipped gfx950 fmoe code objects that PyISA does not derive from the code:
    512 VGPRs (256 arch + 256 AccVGPRs), fp32 denormals flushed, IEEE mode and DX10 clamp off."""
    desc = func.codeobject["amdhsa_kernel"]
    desc["amdhsa_next_free_vgpr"] = 512
    desc["amdhsa_accum_offset"] = 256
    desc["amdhsa_next_free_sgpr"] = 102 # s0..s101. The assembler adds VCC and XNACK_MASK for the granulated count (13)
    desc["amdhsa_float_denorm_mode_32"] = 0
    desc["amdhsa_float_denorm_mode_16_64"] = 3
    desc["amdhsa_dx10_clamp"] = 0
    desc["amdhsa_ieee_mode"] = 0
