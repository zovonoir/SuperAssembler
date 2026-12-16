# Copyright Advanced Micro Devices, Inc.
# SPDX-License-Identifier: MIT

"""samples/cdna4/fmoe regenerates the aiter gfx950 fmoe 64x256 code objects byte for byte.

The hashes are those of the .text section and of the kernel descriptor (entry offset masked) of the code objects in the
aiter commits of samples.cdna4.fmoe.fmoe_fp8_4wv.Revision. Needs the ROCm clang, no GPU.
"""

import hashlib
import os
import shutil

import pytest

from samples.cdna4.fmoe.fmoe_fp8_4wv import Activation, FmoeConfig, Revision, generate
from samples.cdna4.fmoe.verify import LLVM, assemble, kernel_descriptor, text_bytes, write_asm

# (revision, activation): (sha256 of .text, sha256 of the kernel descriptor)
SHIPPED: dict[tuple[int, str], tuple[str, str]] = {
    (2279, "silu"): ("c2c946c6ac2456e861d892d9794d5cf7f393b6e9e9505bee33e07b7281d8f376", "75d5a61bdec1cb06f10278c2f6cd144f013bc091bbea561e257c813c07b37078"),
    (2279, "gelu"): ("cccdeefe02e80a709ebaa70060b03160d68d1dae319bb05c2314b18897a5f416", "75d5a61bdec1cb06f10278c2f6cd144f013bc091bbea561e257c813c07b37078"),
    (2507, "silu"): ("1da55f1aae0d2c9fadec76461d6e124870fbd597564e284fd2498dc61a05568c", "75d5a61bdec1cb06f10278c2f6cd144f013bc091bbea561e257c813c07b37078"),
    (2507, "gelu"): ("31f087a738581459bd119034e242ca7824f9440edb7c99ecc30d9b5b27cb2785", "75d5a61bdec1cb06f10278c2f6cd144f013bc091bbea561e257c813c07b37078"),
    (2587, "silu"): ("136db93ec812fb6cb687f430a476056fc0fab78e1c62ec2743d18246f02e9c81", "75d5a61bdec1cb06f10278c2f6cd144f013bc091bbea561e257c813c07b37078"),
    (2587, "gelu"): ("505b2e840814f6fcb114884d70796e63a0dc5cfe7db69fba811a0304e2f8b721", "75d5a61bdec1cb06f10278c2f6cd144f013bc091bbea561e257c813c07b37078"),
    (4449, "silu"): ("8a4edc253afdd0f9651f0826dbcccee13e0708820e083bfd7f1172da72c17198", "75d5a61bdec1cb06f10278c2f6cd144f013bc091bbea561e257c813c07b37078"),
    (4449, "gelu"): ("3d9cff5718c29bfaae8685e9787ee9a18916db2feecbbcd0b038b938f4b7d755", "75d5a61bdec1cb06f10278c2f6cd144f013bc091bbea561e257c813c07b37078"),
}


@pytest.mark.skipif(not (os.path.exists(os.path.join(LLVM, "clang")) or shutil.which("clang")), reason="ROCm clang not available")
@pytest.mark.parametrize("revision", list(Revision), ids=lambda r: f"pr{r.value}")
@pytest.mark.parametrize("activation", list(Activation), ids=lambda a: a.name.lower())
def test_matches_shipped_code_object(tmp_path, revision: Revision, activation: Activation) -> None:
    cfg: FmoeConfig = FmoeConfig(activation, revision)
    asm: str = str(tmp_path / "fmoe.s")
    co: str = str(tmp_path / "fmoe.co")
    write_asm(generate(cfg), asm)
    assemble(asm, co)
    text_sha, kd_sha = SHIPPED[(revision.value, activation.name.lower())]
    assert hashlib.sha256(text_bytes(co)).hexdigest() == text_sha
    assert hashlib.sha256(kernel_descriptor(co)).hexdigest() == kd_sha
