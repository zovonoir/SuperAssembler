# Copyright Advanced Micro Devices, Inc.
# SPDX-License-Identifier: MIT

"""samples/cdna4/fmha_hd256 regenerates the aiter gfx950 FP8 hd256 forward attention code objects byte for byte.

The hashes are those of the .text section and of the kernel descriptor (entry offset masked) of
hsa/gfx950/fmha_v3_fwd/fwd_hd256_fp8.co (PR 4733) and fwd_hd256_fp8_paged_varlen.co (PR 4971) at aiter bfac1117d.
Needs the ROCm clang, no GPU.
"""

import hashlib
import os
import shutil

import pytest

from samples.cdna4.fmha_hd256.fmha_fwd_hd256_fp8 import FmhaConfig, generate
from samples.common.codeobj import LLVM, assemble, kernel_descriptor, text_bytes, write_asm

KD_SHA: str = "976e49173f1fa3eb6da523577932c772e29c535c9002a877ae1a2767af7e8972"

# config: (sha256 of .text, sha256 of the kernel descriptor)
SHIPPED: dict[FmhaConfig, tuple[str, str]] = {
    FmhaConfig(): ("be8254561dc9be4eb733fe420dc909c552775bb286e3542113d31e5c67f42c13", KD_SHA),
    FmhaConfig(paged_varlen=True): ("bb63de0f0b48ecf9a7e32db769d0036a680d9e65268b499965e51d38a569dd4c", KD_SHA),
}


@pytest.mark.skipif(not (os.path.exists(os.path.join(LLVM, "clang")) or shutil.which("clang")), reason="ROCm clang not available")
@pytest.mark.parametrize("cfg", list(SHIPPED), ids=lambda c: c.co_name())
def test_matches_shipped_code_object(tmp_path, cfg: FmhaConfig) -> None:
    asm: str = str(tmp_path / "fmha.s")
    co: str = str(tmp_path / "fmha.co")
    write_asm(generate(cfg), asm)
    assemble(asm, co, "gfx950")
    text_sha, kd_sha = SHIPPED[cfg]
    assert hashlib.sha256(text_bytes(co)).hexdigest() == text_sha
    assert hashlib.sha256(kernel_descriptor(co)).hexdigest() == kd_sha
