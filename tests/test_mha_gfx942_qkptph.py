# Copyright Advanced Micro Devices, Inc.
# SPDX-License-Identifier: MIT

"""samples/cdna3/mha regenerates the aiter PR 3757 gfx942 FP8 batch-prefill MHA code object (ps) byte for byte.

The hashes are those of the .text section and of the kernel descriptor (entry offset masked) of
hsa/gfx942/fmha_v3_fwd/MI308/fmha_fwd_hd128_fp8_causal_qkptph_vph_ps.co at the PR head 09542e4c5. Needs the ROCm clang,
no GPU.
"""

import hashlib
import os
import shutil

import pytest

from samples.cdna3.mha.fmha_fwd_fp8_qkptph import MhaConfig, Variant, generate
from samples.common.codeobj import LLVM, assemble, kernel_descriptor, text_bytes, write_asm

# variant: (sha256 of .text, sha256 of the kernel descriptor)
SHIPPED: dict[Variant, tuple[str, str]] = {
    Variant.PS: ("6acf888ebeef88f1f88cc554ebf42554f09b6ee488111d2107a9c9ec22cdb1fb", "ef8d51946bbd4bac2e4346c9615983d20a927f2d86d5d1e102c4e72223bfd79c"),
}


@pytest.mark.skipif(not (os.path.exists(os.path.join(LLVM, "clang")) or shutil.which("clang")), reason="ROCm clang not available")
@pytest.mark.parametrize("variant", list(SHIPPED), ids=lambda v: v.value[0])
def test_matches_shipped_code_object(tmp_path, variant: Variant) -> None:
    asm: str = str(tmp_path / "mha.s")
    co: str = str(tmp_path / "mha.co")
    write_asm(generate(MhaConfig(variant)), asm)
    assemble(asm, co, "gfx942")
    text_sha, kd_sha = SHIPPED[variant]
    assert hashlib.sha256(text_bytes(co)).hexdigest() == text_sha
    assert hashlib.sha256(kernel_descriptor(co)).hexdigest() == kd_sha
