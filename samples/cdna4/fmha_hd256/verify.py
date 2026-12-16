# Copyright Advanced Micro Devices, Inc.
# SPDX-License-Identifier: MIT

"""Verifies samples/cdna4/fmha_hd256 against the code objects in aiter: .text byte for byte and the kernel descriptor.

    python -m samples.cdna4.fmha_hd256.verify --aiter /path/to/aiter [--work-dir /tmp/fmha_hd256]

fwd_hd256_fp8.co is the one of PR 4733 (5c0fece96), fwd_hd256_fp8_paged_varlen.co the one of PR 4971 (bfac1117d).
Both are unchanged in bfac1117d and later.
"""

import argparse
import os

from samples.common.codeobj import assemble, compare, reference_from_aiter, write_asm

from .fmha_fwd_hd256_fp8 import FmhaConfig, generate

AITER_COMMIT: str = "bfac1117d" # PR 4971


def verify_all(aiter_dir: str, work_dir: str) -> bool:
    os.makedirs(work_dir, exist_ok=True)
    ok: bool = True
    for cfg in (FmhaConfig(), FmhaConfig(paged_varlen=True)):
        name: str = cfg.co_name().removesuffix(".co")
        asm, co, ref = (os.path.join(work_dir, f"{name}{ext}") for ext in (".s", ".co", ".ref.co"))
        write_asm(generate(cfg), asm)
        assemble(asm, co, "gfx950")
        reference_from_aiter(aiter_dir, AITER_COMMIT, cfg.aiter_path(), ref)
        print(f"== {cfg.co_name()} (aiter {AITER_COMMIT})")
        ok &= compare(co, ref, arch="gfx950")
    print("ALL IDENTICAL" if ok else "DIFFERENT")
    return ok


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--aiter", required=True, help="aiter checkout with commit bfac1117d")
    parser.add_argument("--work-dir", default="/tmp/fmha_hd256")
    args = parser.parse_args()
    raise SystemExit(0 if verify_all(args.aiter, args.work_dir) else 1)


if __name__ == "__main__":
    main()
