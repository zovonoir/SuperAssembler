# Copyright Advanced Micro Devices, Inc.
# SPDX-License-Identifier: MIT

"""Reverse engineering helpers for aiter assembly kernels: compare the instruction stream of a generator with the lifted
instruction stream of a reference code object, as PyISA text, before anything is assembled.

Branch targets are compared by position, not by name: the reference binaries name their labels after code offsets and
the generator names them after what they are.
"""

import builtins
import os
import re
import subprocess
from collections.abc import Callable

from superasm.encoding import cdna3 as cdna3_encoding
from superasm.function import Function
from superasm.gen import cdna3_regs, cdna4_regs
from superasm.gen.cdna4_isa import SGprWorkGroupID, VGprWorkItemID, expcnt, kernel, lgkmcnt, vmcnt
from superasm.instruction import Instruction, LabelInst
from superasm.operands import OFF, FConst
from superasm.regs import abs, accregs, neg, sregs, vregs

from .lift_disasm import ISA, lift

ROCM: str = os.environ.get("ROCM_PATH", "/opt/rocm")
REGS: dict = {"gfx942": cdna3_regs, "gfx950": cdna4_regs}


def disassemble_to_file(co_path: str, dis_path: str, arch: str = "gfx950") -> None:
    with open(dis_path, "w") as out:
        subprocess.run([os.path.join(ROCM, "llvm", "bin", "llvm-objdump"), "-d", f"--mcpu={arch}", "--no-show-raw-insn", co_path], check=True, stdout=out)


def emit_statements(func: Function, statements: list[str], arch: str = "gfx950") -> None:
    """Emits the lifted statements of lift_disasm into func"""
    regs = REGS[arch]
    env: dict = {name: getattr(regs, name) for name in ("vcc", "vcc_lo", "vcc_hi", "exec", "exec_lo", "exec_hi", "m0", "scc")}
    env.update(I=ISA[arch](func), s=sregs(102), v=vregs(512), acc=accregs(256), abs=abs, neg=neg, FConst=FConst, OFF=OFF, lgkmcnt=lgkmcnt, vmcnt=vmcnt, expcnt=expcnt)
    env.update({name: getattr(cdna3_encoding, name) for name in dir(cdna3_encoding) if name.startswith("ds_swizzle_")})
    for statement in statements:
        builtins.exec(statement, env)


def lifted_kernel_builder(workgroup_size: int, lds_size: int, arch: str = "gfx950") -> Callable:
    """A @kernel builder that emits lifted statements: builder(file, name, statements) -> KernelFile"""
    @kernel(workgroup_size=workgroup_size, lds_size=lds_size, enable_tid=VGprWorkItemID.X, enable_bid=SGprWorkGroupID.X | SGprWorkGroupID.Y | SGprWorkGroupID.Z)
    def lifted(func: Function, statements: list[str]) -> None:
        emit_statements(func, statements, arch)
    return lifted


def reference_stream(co_path: str, work_dir: str = "/tmp", arch: str = "gfx950") -> list[str]:
    """PyISA text of the instructions of a reference code object, branch targets normalized"""
    dis: str = os.path.join(work_dir, os.path.basename(co_path) + ".dis")
    disassemble_to_file(co_path, dis, arch)
    f: Function = lifted_kernel_builder(64, 64 * 1024, arch)(None, "ref", lift(dis, arch)).kernels["ref"]
    return normalized(f.instructions)


def normalized(instructions: list[Instruction]) -> list[str]:
    """Instruction texts without labels. A branch names the index of the instruction it jumps to"""
    out: list[str] = []
    target: dict[str, int] = {}
    pending: list[str] = []
    for inst in instructions:
        if isinstance(inst, LabelInst):
            pending.append(str(getattr(inst.label, "name", inst.label)))
            continue
        for name in pending:
            target[name] = len(out)
        pending = []
        out.append(inst.eval().strip())
    for i, text in enumerate(out):
        m = re.match(r"^(s_branch|s_cbranch_\w+)\s+(\S+)$", text)
        if m and m.group(2) in target:
            out[i] = f"{m.group(1)} @{target[m.group(2)]}"
    return out


def first_difference(generated: list[str], reference: list[str], context: int = 4) -> int | None:
    """Index of the first different instruction, printed with some context. None if the streams are the same"""
    n: int = min(len(generated), len(reference))
    for i in range(n):
        if generated[i] != reference[i]:
            break
    else:
        if len(generated) == len(reference):
            return None
        i = n
    print(f"first difference at instruction {i} (generated {len(generated)}, reference {len(reference)} instructions)")
    for j in range(max(0, i - context), min(max(len(generated), len(reference)), i + context + 1)):
        g: str = generated[j] if j < len(generated) else "<end>"
        r: str = reference[j] if j < len(reference) else "<end>"
        print(f"{'>>' if g != r else '  '} {j:5d}  gen: {g:60s} ref: {r}")
    return i
