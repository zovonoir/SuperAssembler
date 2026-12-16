# Copyright Advanced Micro Devices, Inc.
# SPDX-License-Identifier: MIT

"""Assemble a generated fmoe kernel to a code object and compare it with a reference code object (aiter/hsa/gfx950/fmoe).

The comparison covers what the GPU executes:
  * the .text section byte for byte, and
  * the 64 byte kernel descriptor (.kd), except kernel_code_entry_byte_offset, which depends on the ELF layout.
The metadata note and symbol tables differ by construction (producer strings, argument names), they are not compared.
"""

import difflib
import os
import struct
import subprocess
import sys
from io import StringIO

from superasm.kernel import KernelFile

ROCM: str = os.environ.get("ROCM_PATH", "/opt/rocm")
LLVM: str = os.path.join(ROCM, "llvm", "bin")


def write_asm(file: KernelFile, path: str) -> None:
    with open(path, "w") as out:
        file.serialize(out)


def assemble(asm_path: str, co_path: str, arch: str = "gfx950") -> None:
    """.s -> loadable code object (shared ELF), as hipModuleLoad expects"""
    subprocess.run([os.path.join(LLVM, "clang"), "-x", "assembler", "-target", "amdgcn-amd-amdhsa", f"-mcpu={arch}", asm_path, "-o", co_path], check=True)


def text_bytes(co_path: str) -> bytes:
    out: str = co_path + ".text.bin"
    subprocess.run([os.path.join(LLVM, "llvm-objcopy"), "-O", "binary", "--only-section=.text", co_path, out], check=True)
    with open(out, "rb") as f:
        return f.read()


def kernel_descriptor(co_path: str) -> bytes:
    """the 64 bytes of the first <kernel>.kd symbol"""
    syms: str = subprocess.run([os.path.join(LLVM, "llvm-readelf"), "-sW", co_path], check=True, capture_output=True, text=True).stdout
    sections: str = subprocess.run([os.path.join(LLVM, "llvm-readelf"), "-SW", co_path], check=True, capture_output=True, text=True).stdout
    kd_addr: int = next(int(line.split()[1], 16) for line in syms.splitlines() if line.strip().endswith(".kd"))
    for line in sections.splitlines():
        parts: list[str] = line.replace("[ ", "[").split()
        if len(parts) > 5 and parts[1] == ".rodata":
            addr, off = int(parts[3], 16), int(parts[4], 16)
            with open(co_path, "rb") as f:
                f.seek(off + kd_addr - addr)
                kd: bytes = f.read(64)
            return kd[:16] + b"\0" * 8 + kd[24:] # mask kernel_code_entry_byte_offset
    raise RuntimeError(f"no .rodata in {co_path}")


def disassemble(co_path: str) -> list[str]:
    text: str = subprocess.run([os.path.join(LLVM, "llvm-objdump"), "-d", "--mcpu=gfx950", "--no-show-raw-insn", "--no-leading-addr", co_path], check=True, capture_output=True, text=True).stdout
    return [line.split("//")[0].rstrip() for line in text.splitlines() if line.startswith("\t")]


def compare(co_path: str, ref_path: str, context: int = 3) -> bool:
    """True if .text and the kernel descriptor match. Prints the first differences otherwise"""
    ok: bool = True
    gen_text, ref_text = text_bytes(co_path), text_bytes(ref_path)
    if gen_text == ref_text:
        print(f".text: identical, {len(ref_text)} bytes")
    else:
        ok = False
        print(f".text: DIFFERENT, generated {len(gen_text)} bytes, reference {len(ref_text)} bytes")
        diff: list[str] = list(difflib.unified_diff(disassemble(ref_path), disassemble(co_path), "reference", "generated", n=context, lineterm=""))
        print("\n".join(diff[:60]))
    gen_kd, ref_kd = kernel_descriptor(co_path), kernel_descriptor(ref_path)
    if gen_kd == ref_kd:
        print("kernel descriptor: identical (64 bytes, entry offset masked)")
    else:
        ok = False
        names: list[str] = ["group_segment", "private_segment", "kernarg_size", "rsvd", "entry_lo", "entry_hi", "rsvd", "rsvd", "rsvd", "rsvd", "rsvd", "rsrc3", "rsrc1", "rsrc2", "props|preload", "rsvd"]
        for i, (g, r) in enumerate(zip(struct.unpack("<16I", gen_kd), struct.unpack("<16I", ref_kd))):
            if g != r:
                print(f"kernel descriptor {names[i]} (+{i * 4}): generated {g:#x}, reference {r:#x}")
    return ok


def reference_from_aiter(aiter_dir: str, commit: str, path: str, out_path: str) -> None:
    """a code object as it was in an aiter commit"""
    blob: bytes = subprocess.run(["git", "-c", "safe.directory=*", "-C", aiter_dir, "show", f"{commit}:{path}"], check=True, capture_output=True).stdout
    with open(out_path, "wb") as f:
        f.write(blob)


def verify_all(aiter_dir: str, work_dir: str) -> bool:
    """Generate every revision and activation, assemble, compare with the code object of the aiter commit of the revision"""
    from .fmoe_fp8_4wv import Activation, FmoeConfig, Revision, generate

    ok: bool = True
    os.makedirs(work_dir, exist_ok=True)
    for rev in Revision:
        for act in Activation:
            cfg: FmoeConfig = FmoeConfig(act, rev)
            stem: str = os.path.join(work_dir, f"pr{rev.value}_{act.name.lower()}")
            write_asm(generate(cfg), stem + ".s")
            assemble(stem + ".s", stem + ".co")
            reference_from_aiter(aiter_dir, rev.aiter_commit, cfg.aiter_path(), stem + ".ref.co")
            print(f"== #{rev.value} {act.name.lower()}: aiter {rev.aiter_commit}:{cfg.aiter_path()}")
            ok = compare(stem + ".co", stem + ".ref.co") and ok
    print("ALL IDENTICAL" if ok else "DIFFERENCES FOUND")
    return ok


if __name__ == "__main__":
    import argparse

    parser = argparse.ArgumentParser(description="Compare generated fmoe code objects with the ones aiter shipped")
    parser.add_argument("--aiter", help="aiter git repository: verify every revision against its commit")
    parser.add_argument("--work", default="/tmp/fmoe_verify")
    parser.add_argument("generated", nargs="?")
    parser.add_argument("reference", nargs="?")
    args = parser.parse_args()
    if args.aiter:
        sys.exit(0 if verify_all(args.aiter, args.work) else 1)
    sys.exit(0 if compare(args.generated, args.reference) else 1)
