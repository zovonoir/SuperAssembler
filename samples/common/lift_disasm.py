# Copyright Advanced Micro Devices, Inc.
# SPDX-License-Identifier: MIT

"""Lift `llvm-objdump -d --no-show-raw-insn` output of a gfx942 or gfx950 kernel to ROCm Super Assembler (PyISA) calls.

Every instruction becomes one call of the typed ISA (`I.<mnemonic>(...)`, CDNA3 or CDNA4), every branch target one
`I.label(...)`. The operands are mapped onto the parameters of the ISA method by its signature, so PyISA type-checks every
operand.

Used to reverse engineer aiter assembly kernels. Usage:

    python -m samples.common.lift_disasm kernel.dis [gfx942|gfx950] > lifted.py

The output is a list of python statements, one per line, that expect `I` (the ISA), `v`, `s`, `acc` (register files) in scope.
"""

import inspect
import re
import sys
from dataclasses import dataclass

from superasm.gen.cdna3_isa import CDNA3
from superasm.gen.cdna4_isa import CDNA4

ISA: dict[str, type] = {"gfx942": CDNA3, "gfx950": CDNA4}

_LINE: re.Pattern[str] = re.compile(r"^\t(?P<mnem>[a-z_0-9]+)(?:\s+(?P<ops>.*?))?\s*//\s*(?P<addr>[0-9A-F]+):")
_LABEL: re.Pattern[str] = re.compile(r"^[0-9a-f]+ <(?P<name>label_[0-9A-Fa-f]+)>:$")
_KERNEL: re.Pattern[str] = re.compile(r"^(?P<addr>[0-9a-f]+) <(?P<name>[^>]+)>:$")
_REG: re.Pattern[str] = re.compile(r"^(?P<kind>[vsa])(?:(?P<one>\d+)|\[(?P<lo>\d+):(?P<hi>\d+)\])$")
_SPECIAL: dict[str, str] = {name: name for name in ("vcc", "vcc_lo", "vcc_hi", "exec", "exec_lo", "exec_hi", "m0", "scc", "vccz", "execz")}
_FILE: dict[str, str] = {"v": "v", "s": "s", "a": "acc"}
_SWIZZLE: dict[str, str] = {"SWAP": "swap", "REVERSE": "reverse", "BROADCAST": "broadcast", "QUAD_PERM": "quadperm", "BITMASK_PERM": "maskperm"}


@dataclass
class Inst:
    addr: int # byte offset from the kernel entry
    mnem: str
    operands: list[str]
    modifiers: list[str]


def split_operands(text: str) -> tuple[list[str], list[str]]:
    """'v[0:3], v5, s[8:11], 0 offen offset:16 lds' -> (['v[0:3]', 'v5', 's[8:11]', '0'], ['offen', 'offset:16', 'lds'])"""
    parts: list[str] = []
    depth: int = 0
    current: str = ""
    for ch in text:
        if ch in "[(":
            depth += 1
        elif ch in "])":
            depth -= 1
        if ch == "," and depth == 0:
            parts.append(current.strip())
            current = ""
        else:
            current += ch
    if current.strip():
        parts.append(current.strip())
    if not parts:
        return [], []
    # the last part holds the last operand followed by space separated modifiers. Modifiers have no operand syntax
    tokens: list[str] = re.findall(r"\S+:\[[^\]]*\]|\S+", parts[-1])
    last: list[str] = []
    modifiers: list[str] = []
    for i, token in enumerate(tokens):
        if i == 0 and not _is_modifier(token):
            last.append(token)
        else:
            modifiers.append(token)
    return parts[:-1] + last, modifiers


def _is_modifier(token: str) -> bool:
    return bool(re.match(r"^(offen|idxen|lds|glc|slc|nt|sc0|sc1|gds|clamp|bound_ctrl|[a-z_0-9]+:.+)$", token))


def operand_expr(op: str) -> str:
    """Python expression for an operand of the disassembly"""
    if op.startswith("|") and op.endswith("|"):
        return f"abs({operand_expr(op[1:-1])})"
    if op.startswith("-") and re.match(r"^-[vsa]", op):
        return f"neg({operand_expr(op[1:])})"
    m = _REG.match(op)
    if m:
        f: str = _FILE[m.group("kind")]
        if m.group("one") is not None:
            return f"{f}[{m.group('one')}]"
        return f"{f}[{m.group('lo')}:{m.group('hi')}]" # PyISA register slices are inclusive like the assembly syntax
    if op in _SPECIAL:
        return _SPECIAL[op]
    if op == "off":
        return "OFF"
    if op.startswith("label_"):
        return repr(op)
    if re.match(r"^-?0x[0-9a-fA-F]+$", op):
        return op
    if re.match(r"^-?\d+$", op):
        return op
    if re.match(r"^-?\d+\.\d+$", op):
        return f"FConst({op})"
    raise ValueError(f"unknown operand {op!r}")


def modifier_kwargs(mnem: str, modifiers: list[str], params: list[str]) -> dict[str, str]:
    kwargs: dict[str, str] = {}
    for mod in modifiers:
        if ":" in mod:
            key, value = mod.split(":", 1)
        else:
            key, value = mod, "1"
        if key == "offset" and "pattern" in params:
            # ds_swizzle_b32: offset:swizzle(SWAP,16) or a raw offset:N, built by the ds_swizzle_* helpers of PyISA
            sw = re.match(r"^swizzle\((\w+),(.*)\)$", value)
            key, value = "pattern", f"ds_swizzle_{_SWIZZLE[sw.group(1)]}({sw.group(2)})" if sw else f"ds_swizzle_bitpattern({value})"
        elif key == "offset":
            # the ISA methods name the offset after its width: offset12 (MUBUF), offset13s (FLAT/GLOBAL), offset16 (DS)
            key = next(p for p in params if p.startswith("offset"))
        if value.startswith("["):
            value = "[" + value[1:-1] + "]"
        if key not in params:
            raise ValueError(f"{mnem}: modifier {mod!r} has no parameter in {params}")
        kwargs[key] = value
    return kwargs


def method_name(mnem: str) -> str:
    """objdump spells the VOP2/VOP1/VOPC encodings with _e32, PyISA without a suffix. _e64 and _dpp are the same"""
    return mnem[:-4] if mnem.endswith("_e32") else mnem


def lift_inst(inst: Inst, arch: str = "gfx950") -> str:
    name: str = method_name(inst.mnem)
    method = getattr(ISA[arch], name, None)
    if method is None:
        raise ValueError(f"PyISA has no {ISA[arch].__name__}.{name}")
    sig: inspect.Signature = inspect.signature(method)
    params: list[str] = [p for p in sig.parameters if p != "self"]
    if name == "s_waitcnt":
        cnt: str = " & ".join(inst.operands + inst.modifiers) # 'vmcnt(12) lgkmcnt(0)' splits into an operand and a 'modifier'
        return f"I.s_waitcnt({cnt})"
    if name == "s_nop":
        return f"I.s_nop({inst.operands[0]})"
    args: list[str] = [operand_expr(op) for op in inst.operands]
    kwargs: dict[str, str] = modifier_kwargs(inst.mnem, inst.modifiers, params)
    positional: list[str] = [p for p in params if p not in kwargs and sig.parameters[p].default is inspect.Parameter.empty or p in ("soffset",)]
    # operands the disassembly omits: no vdst for a buffer load to LDS or an atomic without return
    if params and params[0] == "vdst" and len(args) == len([p for p in positional if p != "soffset"]) - 1 + (1 if "soffset" in positional else 0) and (
        "lds" in kwargs or name.startswith(("global_atomic", "buffer_atomic", "flat_atomic"))):
        args.insert(0, "None")
    return f"I.{name}({', '.join(args + [f'{k}={v}' for k, v in kwargs.items()])})"


def parse(path: str) -> tuple[str, list[Inst], dict[int, str]]:
    kernel_name: str = ""
    base: int = 0
    insts: list[Inst] = []
    labels: dict[int, str] = {}
    pending: list[str] = []
    for line in open(path):
        line = line.rstrip("\n")
        m = _LABEL.match(line)
        if m:
            pending.append(m.group("name"))
            continue
        m = _KERNEL.match(line)
        if m:
            kernel_name, base = m.group("name"), int(m.group("addr"), 16)
            continue
        m = _LINE.match(line)
        if m:
            addr: int = int(m.group("addr"), 16) - base
            for label in pending:
                labels[addr] = label
            pending = []
            ops, mods = split_operands(m.group("ops") or "")
            insts.append(Inst(addr, m.group("mnem"), ops, mods))
    return kernel_name, insts, labels


def lift(path: str, arch: str = "gfx950") -> list[str]:
    _, insts, labels = parse(path)
    out: list[str] = []
    for inst in insts:
        if inst.addr in labels:
            out.append(f"I.label({labels[inst.addr]!r})")
        out.append(lift_inst(inst, arch))
    return out


if __name__ == "__main__":
    for statement in lift(sys.argv[1], sys.argv[2] if len(sys.argv) > 2 else "gfx950"):
        print(statement)
