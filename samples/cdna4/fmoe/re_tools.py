# Copyright Advanced Micro Devices, Inc.
# SPDX-License-Identifier: MIT

"""Reverse engineering helpers for the aiter gfx950 fmoe kernels: compare the instruction stream of a generator with the
lifted instruction stream of a reference code object, as PyISA text, before anything is assembled.

Branch targets are compared by position, not by name: the reference binaries name their labels after code offsets and
the generator names them after what they are.
"""

import builtins
import os
import re
import subprocess

from superasm.function import Function
from superasm.instruction import Instruction, LabelInst
from superasm.gen.cdna4_isa import CDNA4, SGprWorkGroupID, VGprWorkItemID, kernel
from superasm.gen import cdna4_regs
from superasm.regs import sregs, vregs, accregs, abs, neg
from superasm.operands import FConst, OFF
from superasm.gen.cdna4_isa import lgkmcnt, vmcnt, expcnt

from .lift_disasm import lift

ROCM: str = os.environ.get("ROCM_PATH", "/opt/rocm")


def disassemble_to_file(co_path: str, dis_path: str) -> None:
    with open(dis_path, "w") as out:
        subprocess.run([os.path.join(ROCM, "llvm", "bin", "llvm-objdump"), "-d", "--mcpu=gfx950", "--no-show-raw-insn", co_path], check=True, stdout=out)


@kernel(workgroup_size=256, lds_size=65536, enable_tid=VGprWorkItemID.X, enable_bid=SGprWorkGroupID.X | SGprWorkGroupID.Y | SGprWorkGroupID.Z)
def lifted_kernel(func: Function, statements: list[str]) -> None:
    """Emits the lifted statements of lift_disasm"""
    env: dict = {name: getattr(cdna4_regs, name) for name in ("vcc", "vcc_lo", "vcc_hi", "exec", "exec_lo", "exec_hi", "m0", "scc")}
    env.update(I=CDNA4(func), s=sregs(102), v=vregs(512), acc=accregs(256), abs=abs, neg=neg, FConst=FConst, OFF=OFF, lgkmcnt=lgkmcnt, vmcnt=vmcnt, expcnt=expcnt)
    for statement in statements:
        builtins.exec(statement, env)


def reference_stream(co_path: str, work_dir: str = "/tmp") -> list[str]:
    """PyISA text of the instructions of a reference code object, branch targets normalized"""
    dis: str = os.path.join(work_dir, os.path.basename(co_path) + ".dis")
    disassemble_to_file(co_path, dis)
    f: Function = lifted_kernel(None, "ref", lift(dis)).kernels["ref"]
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
