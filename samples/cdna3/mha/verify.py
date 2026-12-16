# Copyright Advanced Micro Devices, Inc.
# SPDX-License-Identifier: MIT

"""Verifies samples/cdna3/mha against the code object of aiter PR 3757: .text byte for byte and the kernel descriptor.

    python -m samples.cdna3.mha.verify --aiter /path/to/aiter [--work-dir /tmp/mha]

The aiter checkout needs the PR ref: git fetch origin pull/3757/head:refs/prsrc/3757
"""

import argparse
import os

from samples.common.codeobj import assemble, compare, reference_from_aiter, write_asm

from .fmha_fwd_fp8_qkptph import MhaConfig, Variant, generate

PR_HEAD: str = "09542e4c5" # last commit of PR 3757, the ps code object is the one of c9041feb7


def verify_all(aiter_dir: str, work_dir: str) -> bool:
    os.makedirs(work_dir, exist_ok=True)
    ok: bool = True
    for cfg in (MhaConfig(Variant.PS),):
        name: str = cfg.variant.value[0]
        asm, co, ref = (os.path.join(work_dir, f"{name}{ext}") for ext in (".s", ".co", ".ref.co"))
        write_asm(generate(cfg), asm)
        assemble(asm, co, "gfx942")
        reference_from_aiter(aiter_dir, PR_HEAD, cfg.aiter_path(), ref)
        print(f"== {cfg.co_name()} (aiter {PR_HEAD})")
        ok &= compare(co, ref, arch="gfx942")
    print("ALL IDENTICAL" if ok else "DIFFERENT")
    return ok


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--aiter", required=True, help="aiter checkout with refs/prsrc/3757")
    parser.add_argument("--work-dir", default="/tmp/mha")
    args = parser.parse_args()
    raise SystemExit(0 if verify_all(args.aiter, args.work_dir) else 1)


if __name__ == "__main__":
    main()
