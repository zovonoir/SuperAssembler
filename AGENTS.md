<!-- Copyright Advanced Micro Devices, Inc. -->
<!-- SPDX-License-Identifier: MIT -->

# AGENTS.md — ROCm Super Assembler

> Guidance for AI coding agents working in the **ROCm Super Assembler** repository.
>
> Read this file before changing code. It documents the repository layout, current APIs, invariants, and expected development workflow.

---

## 1. What ROCm Super Assembler Is

ROCm Super Assembler is an **AMDGPU ISA macro-assembly language embedded in Python**. Python code constructs strongly typed AMDGPU assembly instructions that are serialized for the LLVM AMDGPU assembler.

ROCm Super Assembler provides:

- Python APIs for emitting AMDGPU instructions.
- Encoding-specific operand validation.
- SGPR, VGPR, AGPR, TTMP, and LDS allocation helpers.
- HSA kernel metadata and code-object descriptor generation.
- DWARF debug-information generation.
- Runtime compilation and launch through `rocm-bindings-hip`.
- Experimental register, LDS, buffer, and memory-access tracing.

ROCm Super Assembler provides generated typed instruction signatures such as:

```py
def ds_write_b96(vaddr: VReg, vdata: Sequence[VReg] | Sequence[AccReg], offset16: int | None = None, gds: int | None = None): 
    """[ENC_DS] Store 96 bits of data from a vector input register into a data share."""
    ...

ds_write_b96(v[0], v[2:4], 1024) # use this style
ds_write_b96(vaddr=v[0], vdata=v[2:4], offset16=1024) # avoid this style, unless you need to specify multiple optional modifiers, offset16 and gds in this example
```

Avoid using the parameter names `vaddr`, `vdata`, `offset16`, etc. Those are generated from the spec XML and custom encoding implementations and can change when ROCm Super Assembler is regenerated.
Instead only use positional arguments as they are fixed to the ISA and don't change.

The represented architectures are:

| Architecture | Common LLVM targets | Product class | Generated Python API |
|---|---|---|---|
| **CDNA3** | `gfx940`, `gfx942` | Instinct MI300-class | `superasm/gen/cdna3_*.py` |
| **CDNA4** | `gfx950` | Instinct MI350-class | `superasm/gen/cdna4_*.py` |

Architecture reference material is under:

- `doc/machine_readable_spec/cdna3/`
- `doc/machine_readable_spec/cdna4/`
- `isa/cdna3/`
- `isa/cdna4/`

ROCm Super Assembler has two main components:

1. **Assembly generation** — the core `superasm/` package and generated APIs in `superasm/gen/`.
2. **Runtime compilation and launch** — `superasm/rtc/`, based on `rocm-bindings-hip` (`rocm.bindings.hip`).

The runtime is optional. Core assembly generation does not require a GPU.

---

## 2. Supported Python and Dependencies

### Python version

Python **3.12 or newer** is required.

The codebase uses Python 3.12 features, including:

- `type` alias statements.
- PEP 695 generic syntax.
- `ParamSpec` and `Concatenate`.
- Generic function and decorator definitions.

### Package names

- Distribution name: `rocm_superassembler`
- Import package: `superasm`

### Core dependency

The core package depends on:

- `pyyaml>6.0.0`

Keep the core dependency set small.

### Optional dependency groups

The authoritative dependency definitions are in `pyproject.toml`:

| Extra | Purpose |
|---|---|
| `rtc` | `rocm-bindings-hip>10.0.0.0.1.1` |
| `test` | `pytest`, `pyelftools>=0.30` |
| `dev` | `ruff<0.16.0`, `pre-commit`, `pyright>=1.1.414`, `xmltodict>=1.0.2` |
| `experimental` | `pytest`, `nicegui`, `plotly`, `numpy<2.3,>=1.23.5` |
| `samples` | `numpy<2.3,>=1.23.5`, `ml_dtypes>=0.5.4`, `jupyter>=1.1.1`, `ipykernel`, `nbstripout` |

Additional requirement files are available at repository root:

- `rtc-requirements.txt`
- `sample-requirements.txt`
- `experimental-requirements.txt`

Prefer extras from `pyproject.toml` for repository development.

### Installation

Run these commands from the repository root:

```sh
# Core package
python3.12 -m pip install .

# Editable development installation
python3.12 -m pip install -e .

# Full development environment
python3.12 -m pip install -e ".[rtc,test,dev,experimental,samples]"

# Create the repository's standard virtual environment
make setup-venv
```

The `Makefile` creates `.venv` and installs:

```sh
pip install -e ".[dev,rtc,test,experimental,samples]"
```

Install experimental dependencies when working on the tracker or viewer:

```sh
.venv/bin/pip install -e ".[experimental]"
```

---

## 3. Assertions and Environment Variables

ROCm Super Assembler relies extensively on assertions for validating assembly construction. Develop and validate kernels without `python -O`.

Optimization removes assertions and can hide:

- Invalid operand shapes.
- Invalid or freed register use.
- Register-pair alignment errors.
- Allocator ownership errors.
- Resource-tracker out-of-bounds detection.
- Malformed assembly conditions.

Use optimized Python only after validating the kernel and only when code-generation overhead matters.

Environment variables include:

| Variable | Default | Purpose |
|---|---:|---|
| `SUPERASM_ENFORCE_GPR_TUPLE_ALIGNMENT` | `True` | Enforce even alignment for multi-register operands checked as 64-bit tuples. |
| `SUPERASM_VALIDATE_KERNEL_ARGUMENTS` | `__debug__` | Validate runtime arguments against kernel metadata. |
| `SUPERASM_ALLOCATION_TRACKER_VALIDATE_ACCESS` | `__debug__` | Validate modeled access endpoints against declared resources. |

---

## 4. Repository Layout

```text
root/
├── AGENTS.md
├── README.md
├── CHANGELOG.md
├── LICENSE
├── SECURITY.md
├── Makefile
├── pyproject.toml
│
├── generate_isa.py
├── generate_samples.py
├── launch.py
├── debug.py
├── kernel_tracker.py
│
├── rtc-requirements.txt
├── sample-requirements.txt
├── experimental-requirements.txt
│
├── doc/
│   ├── dbg_line.s
│   ├── demo_short.gif
│   └── machine_readable_spec/
│       ├── source.txt
│       ├── cdna3/
│       │   └── README.md
│       └── cdna4/
│           └── README.md
│
├── isa/
│   ├── amdgpu_isa_cdna3.xml
│   ├── amdgpu_isa_cdna4.xml
│   ├── cdna3/
│   │   ├── inst_by_encoding.txt
│   │   ├── operands/
│   │   ├── ds.md
│   │   ├── flat.md
│   │   ├── mtbuf.md
│   │   ├── mubuf.md
│   │   ├── smem.md
│   │   ├── sop1.md ... sopp.md
│   │   └── vop1.md ... vopc.md
│   └── cdna4/
│       ├── inst_by_encoding.txt
│       ├── diff.md
│       ├── ds.md
│       ├── mubuf.md
│       ├── vop1.md ... vop3p.md
│       ├── vop3_diff.md
│       └── operands/
│
├── superasm/
│   ├── __init__.py
│   ├── operands.py
│   ├── regs.py
│   ├── instruction.py
│   ├── function.py
│   ├── kernel.py
│   ├── asmfile.py
│   ├── debuginfo.py
│   ├── dwarf.py
│   ├── amdhsa.py
│   ├── kerneldesc.py
│   │
│   ├── analysis/
│   │   └── gfx9_func_finalize.py
│   │
│   ├── encoding/
│   │   ├── generic.py
│   │   ├── cdna3.py
│   │   └── cdna4.py
│   │
│   ├── gen/
│   │   ├── cdna3_inst.py
│   │   ├── cdna3_isa.py
│   │   ├── cdna3_regs.py
│   │   ├── cdna4_inst.py
│   │   ├── cdna4_isa.py
│   │   └── cdna4_regs.py
│   │
│   ├── std/
│   │   ├── generic.py
│   │   ├── gpr_allocator.py
│   │   ├── lds_allocator.py
│   │   ├── cdna3/
│   │   │   ├── lib.py
│   │   │   └── mubuf.py
│   │   └── cdna4/
│   │       ├── lib.py
│   │       └── mubuf.py
│   │
│   ├── rtc/
│   │   ├── build_utils.py
│   │   ├── hip_utils.py
│   │   └── program.py
│   │
│   └── experimental/
│       ├── addressing/
│       ├── kernel_builder.py
│       ├── kernel_cache.py
│       ├── kernel_executer.py
│       ├── kernel_tracker.py
│       ├── kernel_viewer_server.py
│       ├── pytest_utils.py
│       ├── shm_interface.py
│       └── viewer_framework.py
│
├── samples/
│   ├── launch.py
│   ├── gemm_tile.py
│   ├── gen_asm/
│   │   ├── cdna3/
│   │   ├── cdna4/
│   │   └── rdna3_5/
│   ├── cdna3/
│   │   ├── buffer_load_addressing.py
│   │   ├── gemm_fp8_8w.py
│   │   ├── gemm_tile.py
│   │   ├── hwreg.py
│   │   ├── memrealtime.py
│   │   ├── mha/
│   │   ├── naive_fp32_gemm.py
│   │   ├── read_lds.py
│   │   ├── write_lds.py
│   │   ├── vector_add_*.py
│   │   └── vector_add_mubuf_4k.ipynb
│   ├── cdna4/
│   │   ├── cdna4_jupyter.ipynb
│   │   ├── f8f6f4_format.py
│   │   ├── fmha_hd256/
│   │   ├── fmoe/
│   │   │   ├── fmoe_block_scale.py
│   │   │   ├── fmoe_block_scale_func.py
│   │   │   ├── launch_fmoe.py
│   │   │   ├── launch_fmoe_torch.py
│   │   │   └── fmoe_fp8_4wv.py ...
│   │   ├── gemm_tile.py
│   │   ├── hazard.py
│   │   └── resource_tracking.py
│   └── rdna3_5/
│       └── gemm_tile.py
│
├── tests/
│   ├── conftest.py
│   ├── run.py
│   ├── run_hazards.py
│   ├── test_buffer_load_addressing.py
│   ├── test_debug_sections.py
│   ├── test_elf_roundtrip.py
│   ├── test_encodings.py
│   ├── test_flat_sc1.py
│   ├── test_gpr_allocator.py
│   ├── test_hazards.py
│   ├── test_kernel_cache.py
│   ├── test_lds_addressing.py
│   ├── test_lds_allocator.py
│   ├── test_naive_fp32_gemm_sample.py
│   ├── test_signature_to_str.py
│   ├── test_std_cdna3.py
│   └── test_vector_add_samples.py
│
├── .gdbinit
├── .vscode/
└── .github/
    └── CODEOWNERS
```

---

## 5. ISA Sources of Truth

For instruction and architecture questions, consult sources in this order:

1. `doc/machine_readable_spec/<arch>/README.md`
2. Encoding notes in `isa/<arch>/` (`inst_by_encoding.txt` and the per-encoding Markdown)
3. `isa/amdgpu_isa_<arch>.xml`, the input `generate_isa.py` reads
4. Python signatures in `superasm/encoding/<arch>.py`
5. Generated wrappers in `superasm/gen/<arch>_isa.py`

Use the machine-readable specification for semantics. Use the encoding modules and generated wrappers to determine exact Python call signatures.

### 5.1 gfx950 instruction syntax

[ROCm/amdgpu-isa-spec](https://github.com/ROCm/amdgpu-isa-spec) has the assembler syntax of the gfx950 instructions. It has no file for gfx942.

| File | Content |
|---|---|
| `gfx950/AMDGPUAsmGFX950.rst` | One table per encoding: DS, FLAT, FLAT_GLBL, FLAT_SCRATCH, MTBUF, MUBUF, SMEM, SOP1, SOP2, SOPC, SOPK, SOPP, VOP1, VOP2, VOP3, VOP3P, VOP3PX2, VOPC. A row is one mnemonic with its operands and its modifiers |
| `gfx950/gfx950_operands.rst` | One entry per operand id, e.g. `vdst_89680f`: the size in dwords and the operand kinds that it takes |
| `AMDGPUOperandSyntax.rst` | The syntax of the operand kinds: `v`, `a`, `s`, special registers, constants, expressions |
| `AMDGPUModifierSyntax.rst` | The syntax and the values of each modifier, by encoding |

To look up an instruction, find its row in `AMDGPUAsmGFX950.rst`. A reference `amdgpu_synid_gfx950_<operand>_<id>` is an entry of `gfx950_operands.rst`. Every other `amdgpu_synid_<name>` is an entry of `AMDGPUOperandSyntax.rst` or `AMDGPUModifierSyntax.rst`.

Relation to `isa/cdna4/`:

- `isa/cdna4/operands/` has a copy of the two `gfx950/` files. The operand entries are the same. The modifiers of some rows differ: VOP1 and VOP2 `_dpp` and `_sdwa`, `v_bitop3_*`. When the two disagree, assemble the instruction for gfx950.
- The operand ids are the ids in `isa/cdna4/*.md` (`vdst:89680f`), in the function names of `superasm/encoding/cdna4.py` (`VOP3_vdst_89680f_vsrc_1d4114_src_14b47a_opsel3`) and in the test names of `tests/test_encodings.py`.
- `isa/cdna4/` has Markdown for 6 encodings: DS, MUBUF, VOP1, VOP2, VOP3, VOP3P. `AMDGPUAsmGFX950.rst` has all 18.
- For a new or changed signature in `superasm/encoding/cdna4.py`, take the operands and the modifiers from the row of the instruction.

---

## 6. ISA-Faithful Encoding

ROCm Super Assembler models specific ISA encodings. It does not generally perform automatic encoding promotion or operand swapping.

If an operand does not fit an instruction’s encoding:

1. Check whether operands can legally be reordered.
2. Check whether a reverse comparison mnemonic is appropriate.
3. Use the explicit wider encoding, often an `_e64` form, when required.
4. Verify the generated Python signature and ISA documentation.

Keep operand validation faithful to the represented encoding.

---

## 7. Core Object Model

### 7.1 `Function`

Implementation:

```text
superasm/function.py
```

`Function` is the instruction-recording and kernel-metadata context. It owns:

- `instructions: list[Instruction]`
- `metadata: KernelMetadataMapV3`
- `codeobject: CodeObjectV3`
- `on_finalize`

Important methods include:

```text
get_name()
set_workgroup_size()
get_workgroup_size()
enable_tid()
enable_bid()
set_lds_size()
get_lds_size()

add_arg()
arg_int32()
arg_int64()
arg_srsrc()
arg_ptr64()
arg_ptr64_const()

ld_int32()
ld_int64()
ld_srsrc()
ld_ptr64()
ld_ptr64_const()

add_inst()
label()
finalize()
```

Kernarg order is defined by the order in which `arg_*` or `ld_*` methods are called.

`add_inst()` is the low-level instruction interface:

```python
func.add_inst("s_endpgm")
```

Prefer the generated architecture API whenever an instruction wrapper exists.

`finalize()` delegates to `_gfx9_finalize_func` in:

```text
superasm/analysis/gfx9_func_finalize.py
```

Finalization derives register usage and updates metadata and code-object fields.

### 7.2 `Instruction`

Implementation:

```text
superasm/instruction.py
```

An `Instruction` stores:

- `mnemonic`
- `operands`
- `modifiers`
- Optional trailing comment text
- Optional debug information

`eval()` serializes the instruction.

When an operand is added, `Instruction.add()` copies it with `_detach()`. A `Gpr` index must still be valid at that point. The recorded instruction keeps the copy, so later changes to the allocator-owned object do not change the instruction.

Allocator-owned objects are poisoned after being freed. Recorded instructions retain detached register indices while the allocation object becomes invalid.

### 7.3 Operands

Implementations:

```text
superasm/operands.py
superasm/regs.py
```

Important operand classes and values include:

- `Opr`
- `Mod`
- `Label`
- `NULL`
- `OFF`
- `InlineConst`
- `LiteralConst`
- `IConstEnum`
- `FConst`
- `IVal`

`OFF` is used where an instruction operand is explicitly unused:

```python
I.buffer_load_dwordx4(
    vdst=OFF,
    vaddr=vaddr,
    srsrc=srsrc,
    offen=1,
    lds=1,
)
```

### 7.4 Registers

Important register classes include:

- `SReg`
- `VReg`
- `AccReg`
- `TtmpReg`
- `RegArray[TGPR]`
- `RegFile[TGPR]`
- `RegPair`

Convenience aliases include:

- `SRegs`
- `VRegs`
- `AccRegs`
- `TtmpRegs`

A `RegArray` represents a contiguous, monotonically increasing register range.

Generated `RegFile` slicing uses an inclusive stop index:

```python
pair = s[4:5]  # s[4:5], two registers
```

`RegFile.block(start, count)` uses count semantics:

```python
pair = s.block(4, 2)  # s[4:5], two registers
```

Special registers are generated in:

```text
superasm/gen/cdna3_regs.py
superasm/gen/cdna4_regs.py
```

Examples include:

- `m0`
- `scc`
- `vcc`
- `exec`
- `flat_scratch`
- `xnack_mask`

Use register allocators for ordinary GPRs. Use generated register values for ABI-defined and architectural special registers.

---

## 8. Instruction-Emission Styles

### Architecture-local instruction context

```python
I: CDNA3 = CDNA3(func)
I.s_waitcnt(lgkmcnt(0))
I.s_endpgm()
```

Use this style for new kernel code. It makes the recording target explicit and is suitable for concurrent kernel generation.

### Global instruction context

```python
s_waitcnt(lgkmcnt(0))
```

Generated free functions resolve their target through `Context.get()`.

`KernelFile.function_begin()` configures this context.

### Raw instruction interface

```python
func.add_inst("custom_or_unwrapped_mnemonic", operand0, operand1)
```

Use this when no generated wrapper exists. Verify operand serialization and add tests.

---

## 9. Kernel Construction

### 9.1 `@kernel`

Implementation:

```text
superasm/kernel.py
```

The `@kernel` decorator wraps a builder with the form:

```python
def build_kernel(func: Function, ...) -> None:
    ...
```

The decorated builder returns a `KernelFile`.

Supported decorator arguments are:

```python
@kernel(
    workgroup_size=64,
    lds_size=0,
    enable_tid=VGprWorkItemID.X,
    enable_bid=SGprWorkGroupID.X,
    dbg_options=DbgOptions.Non,
)
```

The wrapper also accepts:

- `file: KernelFile | None`
- `func_name: str | None`
- The builder’s positional and keyword arguments

### 9.2 `@kernel_ret`

Use `@kernel_ret` when code generation must return companion host-side data.

A decorated builder returns:

```python
tuple[KernelFile, R]
```

An example is:

```text
samples/cdna3/hwreg.py
```

### 9.3 `KernelFile`

A `KernelFile` owns one or more named `Function` objects.

```python
from superasm.debuginfo import DbgOptions
from superasm.function import Function
from superasm.gen.cdna3_isa import CDNA3
from superasm.kernel import KernelFile

kernel_file: KernelFile = KernelFile(dbg_options=DbgOptions.Non)
func: Function = kernel_file.function_begin(
    name="my_kernel",
    workgroup_size=64,
    lds_size=0,
)
I: CDNA3 = CDNA3(func)

I.s_endpgm()

kernel_file.function_end()

with open("my_kernel.s", "w", encoding="utf-8") as output:
    kernel_file.serialize(output)
```

`function_begin()`:

- Creates a `Function`.
- Sets the global `Context`.
- Emits the entry label.
- Adds the function to `KernelFile.kernels`.

`function_end()`:

- Ensures the function terminates with an `s_endpgm` instruction.
- Calls `Function.finalize()`.

Emit `I.s_endpgm()` explicitly in kernel builders so control flow remains visible.

---

## 10. Idiomatic Kernel Pattern

For new kernels:

1. Create a local instruction context.
2. Use register allocators.
3. Model ABI-provided registers by allocating them first.
4. Add kernargs in launch order.
5. Use `with` blocks or explicit `.free()` calls for temporary allocations.
6. Treat freed allocations as invalid.
7. Emit `I.s_endpgm()` explicitly.
8. Set the final LDS size when an LDS allocator is used.

```python
from superasm.gen.cdna3_isa import (
    CDNA3,
    DbgOptions,
    Function,
    SGprWorkGroupID,
    VGprWorkItemID,
    kernel,
    lgkmcnt,
    vmcnt,
)
from superasm.regs import SReg, SRegs, VReg
from superasm.std.gpr_allocator import (
    SGprAllocator,
    VGprAllocator,
    sgpr_alloc,
    vgpr_alloc,
)


WORKGROUP_SIZE: int = 64


@kernel(
    workgroup_size=WORKGROUP_SIZE,
    lds_size=0,
    enable_tid=VGprWorkItemID.X,
    enable_bid=SGprWorkGroupID.X,
    dbg_options=DbgOptions.Non,
)
def vector_add(func: Function) -> None:
    I: CDNA3 = CDNA3(func)

    s: SGprAllocator = sgpr_alloc()
    v: VGprAllocator = vgpr_alloc()

    kargptr: SRegs = s.alloc(2, align=2, name="kargptr")
    block_id_x: SReg = s.alloc(name="block_id_x")
    thread_id_x: VReg = v.alloc(name="thread_id_x")

    offset_a: int = func.arg_srsrc("a")
    offset_b: int = func.arg_srsrc("b")
    offset_c: int = func.arg_srsrc("c")

    byte_offset: VReg = v.alloc(name="byte_offset")
    I.v_lshlrev_b32(byte_offset, 2, thread_id_x)

    with (
        s.alloc(4, align=4, name="srsrc_a") as srsrc_a,
        s.alloc(4, align=4, name="srsrc_b") as srsrc_b,
        s.alloc(4, align=4, name="srsrc_c") as srsrc_c,
        v.alloc(name="lhs") as lhs,
        v.alloc(name="rhs") as rhs,
        v.alloc(name="result") as result,
    ):
        I.s_load_dwordx4(srsrc_a, kargptr, soffset=offset_a)
        I.s_load_dwordx4(srsrc_b, kargptr, soffset=offset_b)
        I.s_load_dwordx4(srsrc_c, kargptr, soffset=offset_c)
        I.s_waitcnt(lgkmcnt(0))

        I.buffer_load_dword(
            vdst=lhs,
            vaddr=byte_offset,
            srsrc=srsrc_a,
            offen=1,
        )
        I.buffer_load_dword(
            vdst=rhs,
            vaddr=byte_offset,
            srsrc=srsrc_b,
            offen=1,
        )
        I.s_waitcnt(vmcnt(0))

        I.v_add_f32(result, lhs, rhs)
        I.buffer_store_dword(
            vdata=result,
            vaddr=byte_offset,
            srsrc=srsrc_c,
            soffset=0,
            offen=1,
        )

    v.free(byte_offset)
    I.s_endpgm()
```

The exact ABI allocation sequence depends on `enable_tid`, `enable_bid`, and kernel descriptor settings.

Useful end-to-end examples include:

- `samples/cdna3/vector_add_cpp_mubuf.py`
- `samples/cdna3/vector_add_global_load.py`
- `samples/cdna3/vector_add_mubuf_4k.py`
- `samples/cdna3/hwreg.py`
- `samples/cdna4/fmoe/fmoe_block_scale_func.py`
- `samples/cdna4/resource_tracking.py`
- `samples/cdna4/hazard.py`

---

## 11. GPR Allocation

Implementation:

```text
superasm/std/gpr_allocator.py
```

Allocator constructors:

```python
from superasm.std.gpr_allocator import (
    accgpr_alloc,
    sgpr_alloc,
    ttmpgpr_alloc,
    vgpr_alloc,
)

s = sgpr_alloc()
v = vgpr_alloc()
a = accgpr_alloc()
t = ttmpgpr_alloc()
```

Default capacities are:

| Allocator | Default capacity |
|---|---:|
| `sgpr_alloc()` | 102 SGPRs |
| `vgpr_alloc()` | 256 VGPRs |
| `accgpr_alloc()` | 256 AGPRs |
| `ttmpgpr_alloc()` | 16 TTMP registers |

Allocator aliases include:

- `SGprAllocator`
- `VGprAllocator`
- `AccGprAllocator`
- `TtmpGprAllocator`

### Allocation behavior

```python
single: SReg = s.alloc()
array: SRegs = s.alloc(4, align=4)
groups = s.alloc([2, 4, 1], align=2)
```

`alloc()` accepts:

- `num: int | Sequence[int]`
- `align: int`
- `array: bool`
- `name: str | None`

Return behavior:

- One register and `array=False` returns a single GPR.
- More than one register returns a `RegArray`.
- A sequence of lengths returns a `GprTuple`.

### Lifetime management

Explicit free:

```python
tmp: VReg = v.alloc(name="tmp")
v.free(tmp)
```

Context management:

```python
with v.alloc(name="tmp") as tmp:
    I.v_mov_b32(tmp, 0)
```

After free:

- A single register’s index is set to `-1`.
- Registers inside a `RegArray` are poisoned.
- The deleter is cleared.
- The range is returned to the allocator.
- Adjacent free ranges are merged.

### Register counts in the kernel metadata

The allocators do not set the register counts of a kernel. `Function.finalize()` (`superasm/analysis/gfx9_func_finalize.py`) reads the operands of all recorded instructions. The highest SGPR, VGPR and AGPR index in them sets `sgpr_count`, `vgpr_count`, `agpr_count`, `amdhsa_next_free_sgpr` and `amdhsa_next_free_vgpr`.

- A free does not change the counts. It lets a later allocation use the registers again. That keeps the highest index low.
- A free at the end of a kernel has no effect, because no allocation follows. You can skip it.
- An allocated register that no instruction uses does not count.
- The same is true for LDS: `lds.max_allocated` is a high-water address (section 12).

### Diagnostics and callbacks

```python
s.print_used()
s.print_free()
```

Allocator callbacks are configured with:

```python
allocator.set_on_alloc(callback)
allocator.set_on_free(callback)
```

`KernelTracker.register_gpr_allocator()` installs these callbacks automatically.

---

## 12. LDS Allocation

Implementation:

```text
superasm/std/lds_allocator.py
```

```python
from superasm.std.lds_allocator import Lds, LdsAllocator

lds: LdsAllocator = LdsAllocator(size=64 * 1024, banks=32)
tile: Lds = lds.alloc(
    element_size=4,
    elements=1024,
    name="tile",
)

element_3_address: int = tile[3]
tile.free()
```

An `Lds` allocation stores:

- `start`
- `size`
- `end`, which is exclusive
- `element_size`
- `elements`
- Allocation name and deleter

`len(allocation)` returns its size in bytes.

### Pinned and grouped allocations

`alloc()` supports:

- Scalar or sequence `element_size`
- Scalar or sequence `elements`
- `name`
- `addr_pin`

Sequence allocations return `LdsTuple`.

`alloc_with_padding()` allocates equally sized regions separated by reusable padding:

```python
segments: list[Lds] = lds.alloc_with_padding(
    num_allocs=4,
    element_size=4,
    elements=64,
    padding_size=4,
    name="segment",
)
```

### LDS metadata

Set the kernel LDS size from the allocator high-water address:

```python
func.set_lds_size(lds.max_allocated)
```

`max_allocated` is the highest exclusive address reached by an LDS allocation. It does not decrease when allocations are freed.

---

## 13. CDNA Standard Library

Implementations:

```text
superasm/std/cdna3/lib.py
superasm/std/cdna3/mubuf.py
superasm/std/cdna4/lib.py
superasm/std/cdna4/mubuf.py
```

### `StdLib`

CDNA3:

```python
from superasm.std.cdna3.lib import StdLib
```

CDNA4:

```python
from superasm.std.cdna4.lib import StdLib
```

Create a function-bound instance:

```python
std: StdLib = StdLib(func)
```

Important CDNA3 helpers include:

- `init_regs`
- `lane_id64`
- `lane_id32`
- `active_lane_cnt64`
- `active_lane_cnt32`
- `get_vmcnt`
- `get_lgkmcnt`
- `get_exptcnt`
- `xcc_id`
- `s_add_u64`
- `s_add_u64_u32`
- `v_add_u64`
- `v_add_u64_u32`
- `s_sub_u64`
- `s_sub_u64_u32`
- `v_sub_u64`
- `v_sub_u64_u32`
- `uint_div`
- `scalar_writeback`
- `get_memrealtime`
- `memrealtime_region`

Every helper must receive all registers and resources it consumes through its parameters.

After scalar stores, wait as required and call:

```python
std.scalar_writeback()
```

This emits `s_dcache_wb` followed by `s_waitcnt(lgkmcnt(0))`. CDNA4 `StdLib` is a subclass of this class.

---

## 14. MUBUF Resources

Implementations:

```text
superasm/std/cdna3/mubuf.py
superasm/std/cdna4/mubuf.py
```

Important definitions include:

- `BufSrd`
- `BufSrdUnion`
- `AddTID`
- `VMMode`
- `DataFormat`
- `NumericFormat`
- `IndexStride`
- `mubuf_host`
- `bufsrd_from_u32s`
- `u32_from_bufsrd`

```python
from superasm.std.cdna3.mubuf import BufSrd, mubuf_host

srsrc: BufSrd = mubuf_host(
    base=device_address,
    num_records=num_bytes,
    stride=0,
)
```

`mubuf_host()` constructs a 128-bit buffer resource descriptor.

Pass an integer address:

```python
srsrc = mubuf_host(
    int(device_pointer),
    num_records=num_bytes,
)
```

---

## 15. Runtime Compilation and Launch

Runtime implementations:

```text
superasm/rtc/build_utils.py
superasm/rtc/program.py
superasm/rtc/hip_utils.py
```

Runtime use requires ROCm and `rocm-bindings-hip`. `superasm.rtc.hip_utils` re-exports `hip` and `hiprtc` from `rocm.bindings`.

### Build and launch once

```python
from superasm.rtc.build_utils import launch_func

launch_func(
    vector_add,
    grid=(num_blocks, 1, 1),
    block=(64, 1, 1),
    srsrc_a,
    srsrc_b,
    srsrc_c,
)
```

Argument values are passed in call order. Keep this order consistent with the kernel’s `arg_*` and `ld_*` calls.

### Build once and call repeatedly

```python
from superasm.rtc.build_utils import build_kernel_func
from superasm.rtc.hip_utils import hip, hip_check

module, runtime_function = build_kernel_func(vector_add)

runtime_function(
    (num_blocks, 1, 1),
    (64, 1, 1),
    srsrc_a,
    srsrc_b,
    srsrc_c,
)

hip_check(hip.hipDeviceSynchronize())
module.write_code_object("vector_add.co")
```

Build helpers include:

- `compile`
- `build_kernel_file`
- `build_kernel_func`
- `build_kernel_str`
- `launch_func`

When architecture detection does not provide a target, the fallback architecture is:

```text
gfx950
```

Assembly compilation uses flags equivalent to:

```text
-ggdb3
-x assembler
-target amdhsa-amd-amdgcn
--offload-arch=<arch>
-Wno-unused-command-line-argument
```

### Runtime argument validation

When `SUPERASM_VALIDATE_KERNEL_ARGUMENTS` is enabled, `superasm.rtc.program.Function.call()` checks:

- Runtime argument count.
- Pointer versus by-value classification.
- 8-byte alignment of a pointer argument's kernarg offset.
- Per-argument byte size. A bare Python `int` is treated as an 8-byte device pointer. Wrap scalars in a `ctypes` type.
- Total kernarg-segment size.

Use explicit `ctypes` values for scalar by-value arguments.

---

## 16. Generated ISA API

Generated files:

```text
superasm/gen/cdna3_inst.py
superasm/gen/cdna3_isa.py
superasm/gen/cdna3_regs.py
superasm/gen/cdna4_inst.py
superasm/gen/cdna4_isa.py
superasm/gen/cdna4_regs.py
```

These files are produced by `generate_isa.py`. Modify the generator or encoding definitions and regenerate the outputs.

The generated architecture modules contain:

- The `CDNA3` or `CDNA4` local instruction context.
- One class method per generated instruction.
- Global-context instruction functions.
- Common kernel and operand imports.

The instruction modules contain `Instructions`, a `StrEnum` of emitted mnemonics.

The register modules contain:

- Individual register constants.
- Register-file objects.
- Architectural special-register values.

### Generation pipeline

```text
Machine-readable ISA XML
        +
superasm/encoding/generic.py
superasm/encoding/cdna3.py
superasm/encoding/cdna4.py
        |
        v
generate_isa.py
        |
        v
superasm/gen/<arch>_isa.py
superasm/gen/<arch>_inst.py
superasm/gen/<arch>_regs.py
```

Run from the repository root:

```sh
python3.12 generate_isa.py
```

Regenerate checked-in sample assembly with:

```sh
python3.12 generate_samples.py
```

Sample assembly is written under:

```text
samples/gen_asm/
```

When changing an instruction signature:

1. Update the applicable encoding definition.
2. Run `generate_isa.py`.
3. Run formatting, linting, type checking, and tests.
4. Review generated API changes.

---

## 17. Debug Information and ROCgdb

Relevant files:

```text
superasm/debuginfo.py
superasm/asmfile.py
superasm/dwarf.py
debug.py
.gdbinit
.vscode/
```

Enable source-line information with:

```python
@kernel(
    dbg_options=DbgOptions.EmitDwarfDebugLineInfo,
)
```

Available debug options include:

- `DbgOptions.EmitDwarfDebugLineInfo`
- `DbgOptions.EmitStackComments`
- `DbgOptions.PrintEmittedInstToStdOut`
- `DbgOptions.PrintEmittedInstToStdOutWithLineNumber`
- `DbgOptions.Non`

For combined Python code-generation and GPU debugging:

1. Use the VSCode launch configuration named `Python + ROCgdb: debug.py`.
2. Run `debug.py`.
3. Enter the printed process ID at the ROCgdb attach prompt.
4. Wait for both `debugpy` and ROCgdb to attach.

Debug-information coverage is provided by:

- `tests/test_debug_sections.py`
- `tests/test_elf_roundtrip.py`

---

## 18. KernelTracker: Resource-Guided Kernel Design

Relevant files:

```text
superasm/experimental/kernel_tracker.py
superasm/experimental/shm_interface.py
superasm/experimental/addressing/
superasm/experimental/kernel_viewer_server.py
superasm/experimental/viewer_framework.py
samples/cdna4/resource_tracking.py
```

`KernelTracker` records the state of ROCm Super Assembler resource allocators as the Python kernel builder executes.

Its primary resource-analysis use is to answer questions such as:

- Which SGPRs and VGPRs are live at a particular Python source line?
- Which named allocations create the peak register pressure?
- Is allocation failure caused by total usage or fragmentation?
- Which temporary allocation has a longer lifetime than necessary?
- How much contiguous VGPR space is available before a large allocation?
- Which LDS regions are live at a particular source line?
- What is the largest contiguous free LDS region?
- What LDS high-water address must be placed in kernel metadata?
- Can two non-overlapping kernel phases reuse registers or LDS?

The tracker receives allocator events through:

```python
tracker.register_gpr_allocator(s)
tracker.register_gpr_allocator(v)
tracker.register_lds_allocator(lds)
```

Each allocation or free operation publishes a state associated with the Python file, function, and source line that caused it.

### 18.1 Resource-tracking kernel pattern

The following example focuses on allocator lifetimes rather than memory-access modeling:

```python
from pathlib import Path
from typing import Final

from superasm.experimental.kernel_tracker import (
    KernelTracker,
    LDSConfig,
    VMemConfig,
)
from superasm.function import Function
from superasm.gen.cdna4_isa import CDNA4, kernel
from superasm.regs import SReg, SRegs, VReg, VRegs
from superasm.std.gpr_allocator import (
    SGprAllocator,
    VGprAllocator,
    sgpr_alloc,
    vgpr_alloc,
)
from superasm.std.lds_allocator import Lds, LdsAllocator


WORKGROUP_SIZE: Final[int] = 64
TRACE_DIRECTORY: Final[Path] = Path("traces")


@kernel(workgroup_size=WORKGROUP_SIZE)
def resource_guided_kernel(func: Function) -> None:
    I: CDNA4 = CDNA4(func)

    s: SGprAllocator = sgpr_alloc()
    v: VGprAllocator = vgpr_alloc()

    lds_config: LDSConfig = LDSConfig.cdna4()
    vmem_config: VMemConfig = VMemConfig.cdna4()
    lds: LdsAllocator = LdsAllocator(
        size=lds_config.size,
        banks=lds_config.banks,
    )

    trace_path: Path = TRACE_DIRECTORY / f"{func.get_name()}.jsonl"
    tracker: KernelTracker = KernelTracker(
        kernel_tag=func.get_name(),
        lds_config=lds_config,
        vmem_config=vmem_config,
        publish_to_viewer=False,
        jsonl_trace_path=trace_path,
        diff_trace=True,
        clear_previous_dump=True,
    )

    # Registration immediately publishes the initial state of each allocator.
    tracker.register_gpr_allocator(s)
    tracker.register_gpr_allocator(v)
    tracker.register_lds_allocator(lds)

    # ABI resources remain live for most or all of the kernel.
    kargptr: SRegs = s.alloc(2, align=2, name="kargptr")
    block_id_x: SReg = s.alloc(name="block_id_x")
    thread_id_x: VReg = v.alloc(name="thread_id_x")

    # Long-lived kernel resources.
    input_srd: SRegs = s.alloc(4, align=4, name="input_srd")
    output_ptr: SRegs = s.alloc(2, align=2, name="output_ptr")
    tile_a: Lds = lds.alloc(
        element_size=2,
        elements=4096,
        name="tile_a",
    )
    tile_b: Lds = lds.alloc(
        element_size=2,
        elements=4096,
        name="tile_b",
    )

    # Load phase. These VGPRs are visible in the trace until explicitly freed.
    load_addresses: VRegs = v.alloc(
        4,
        align=4,
        name="load_addresses",
    )
    prefetched_a: VRegs = v.alloc(
        16,
        align=4,
        name="prefetched_a",
    )
    prefetched_b: VRegs = v.alloc(
        16,
        align=4,
        name="prefetched_b",
    )

    I.s_nop(0)

    # End the load phase as soon as these values are no longer needed.
    v.free(load_addresses)
    v.free(prefetched_a)
    v.free(prefetched_b)

    # Compute phase can reuse the released VGPR ranges.
    accumulators: VRegs = v.alloc(
        24,
        align=4,
        name="accumulators",
    )
    compute_tmp: VRegs = v.alloc(
        8,
        align=4,
        name="compute_tmp",
    )

    I.s_nop(0)

    v.free(compute_tmp)
    v.free(accumulators)

    # Releasing tile_a creates an LDS gap while tile_b remains live.
    tile_a.free()

    output_stage: Lds = lds.alloc(
        element_size=4,
        elements=1024,
        name="output_stage",
    )

    I.s_nop(0)

    output_stage.free()
    tile_b.free()

    s.free(input_srd)
    s.free(output_ptr)

    # ABI allocations remain valid until instruction emission is complete.
    v.free(thread_id_x)
    s.free(block_id_x)
    s.free(kargptr)

    func.set_lds_size(lds.max_allocated)
    I.s_endpgm()
    tracker.stop()
```

Important properties of this workflow:

- Register allocators are registered before the first allocation.
- The LDS allocator is registered before the first LDS allocation.
- Explicit allocation names appear in the trace.
- Every allocator mutation produces a trace event.
- Source information identifies the allocation or free operation.
- Shortening a Python allocation lifetime changes the resource trace directly.
- `publish_to_viewer=False` supports non-interactive and agent-driven analysis.
- `diff_trace=True` keeps larger traces compact.
- `func.set_lds_size(lds.max_allocated)` uses the observed LDS high-water address.

The tracker installs allocator callbacks. Do not install another callback on the same allocator after registration because `set_on_alloc()` and `set_on_free()` each store one callback.

### 18.2 JSONL state schema

The complete state schema is defined by `KernelState` in:

```text
superasm/experimental/shm_interface.py
```

A reconstructed full state has this shape:

```json
{
  "sequence": 14,
  "kernel_tag": "resource_guided_kernel",
  "source_file": "/workspace/samples/cdna4/resource_guided_kernel.py",
  "source_line": 78,
  "source_func": "resource_guided_kernel",
  "lds": {
    "lds_size": 163840,
    "max_allocated": 16384,
    "banks": 64,
    "used": [
      {
        "start": 0,
        "size": 8192,
        "name": "tile_a"
      },
      {
        "start": 8192,
        "size": 8192,
        "name": "tile_b"
      }
    ],
    "free": [
      {
        "start": 16384,
        "size": 147456,
        "name": "N/A"
      }
    ]
  },
  "regs": {
    "s": {
      "reg_type": "s",
      "max_regs": 102,
      "used": [
        {
          "start": 0,
          "end": 1,
          "name": "kargptr"
        },
        {
          "start": 2,
          "end": 2,
          "name": "block_id_x"
        },
        {
          "start": 4,
          "end": 7,
          "name": "input_srd"
        },
        {
          "start": 8,
          "end": 9,
          "name": "output_ptr"
        }
      ],
      "free": [
        {
          "start": 3,
          "end": 3,
          "name": "N/A"
        },
        {
          "start": 10,
          "end": 101,
          "name": "N/A"
        }
      ]
    },
    "v": {
      "reg_type": "v",
      "max_regs": 256,
      "used": [
        {
          "start": 0,
          "end": 0,
          "name": "thread_id_x"
        },
        {
          "start": 4,
          "end": 7,
          "name": "load_addresses"
        },
        {
          "start": 8,
          "end": 23,
          "name": "prefetched_a"
        },
        {
          "start": 24,
          "end": 39,
          "name": "prefetched_b"
        }
      ],
      "free": [
        {
          "start": 1,
          "end": 3,
          "name": "N/A"
        },
        {
          "start": 40,
          "end": 255,
          "name": "N/A"
        }
      ]
    }
  },
  "buffers": {},
  "accesses": []
}
```

Register spans use inclusive endpoints. Their register count is:

```text
end - start + 1
```

For example:

```json
{
  "start": 8,
  "end": 23,
  "name": "prefetched_a"
}
```

represents 16 registers.

LDS records use a start address and byte size. Their half-open interval is:

```text
[start, start + size)
```

For example:

```json
{
  "start": 8192,
  "size": 8192,
  "name": "tile_b"
}
```

represents:

```text
[8192, 16384)
```

### 18.3 Diff-trace format

With:

```python
diff_trace=True
```

the first JSONL line is a complete state. Each following line contains only fields that changed.

A register allocation can produce a line like:

```json
{
  "sequence": 8,
  "source_line": 70,
  "regs": {
    "v": {
      "used": [
        {
          "start": 0,
          "end": 0,
          "name": "thread_id_x"
        },
        {
          "start": 4,
          "end": 7,
          "name": "load_addresses"
        }
      ],
      "free": [
        {
          "start": 1,
          "end": 3,
          "name": "N/A"
        },
        {
          "start": 8,
          "end": 255,
          "name": "N/A"
        }
      ]
    }
  }
}
```

A later free can produce:

```json
{
  "sequence": 13,
  "source_line": 86,
  "regs": {
    "v": {
      "used": [
        {
          "start": 0,
          "end": 0,
          "name": "thread_id_x"
        },
        {
          "start": 8,
          "end": 23,
          "name": "prefetched_a"
        },
        {
          "start": 24,
          "end": 39,
          "name": "prefetched_b"
        }
      ],
      "free": [
        {
          "start": 1,
          "end": 7,
          "name": "N/A"
        },
        {
          "start": 40,
          "end": 255,
          "name": "N/A"
        }
      ]
    }
  }
}
```

Lists are replaced as complete values in a diff event. Merge dictionaries recursively, but replace lists rather than merging list elements.

### 18.4 Replaying and analyzing a resource trace

The following script reconstructs every state and reports register and LDS pressure by source line:

```python
from __future__ import annotations

import argparse
import json
from collections.abc import Iterator
from dataclasses import dataclass
from pathlib import Path
from typing import Any


type JsonObject = dict[str, Any]


@dataclass(frozen=True)
class ResourceSummary:
    sequence: int
    source_file: str
    source_line: int
    source_func: str
    sgprs_used: int
    sgprs_free: int
    sgpr_largest_free_span: int
    vgprs_used: int
    vgprs_free: int
    vgpr_largest_free_span: int
    lds_live_bytes: int
    lds_free_bytes: int
    lds_largest_free_span: int
    lds_high_water: int
    live_sgpr_names: tuple[str, ...]
    live_vgpr_names: tuple[str, ...]
    live_lds_names: tuple[str, ...]


def merge_state(base: JsonObject, patch: JsonObject) -> JsonObject:
    merged: JsonObject = dict(base)

    for key, patch_value in patch.items():
        base_value: Any = merged.get(key)

        if isinstance(base_value, dict) and isinstance(patch_value, dict):
            merged[key] = merge_state(base_value, patch_value)
        else:
            # Scalars and lists replace the previous value.
            merged[key] = patch_value

    return merged


def replay_trace(path: Path) -> Iterator[JsonObject]:
    state: JsonObject = {}

    with path.open("r", encoding="utf-8") as trace_file:
        for line_number, line in enumerate(trace_file, start=1):
            stripped: str = line.strip()
            if not stripped:
                continue

            patch: JsonObject = json.loads(stripped)
            state = merge_state(state, patch)

            required_keys: tuple[str, ...] = (
                "sequence",
                "source_file",
                "source_line",
                "source_func",
                "lds",
                "regs",
            )
            missing: list[str] = [
                key for key in required_keys if key not in state
            ]
            if missing:
                raise ValueError(
                    f"{path}:{line_number}: incomplete reconstructed state; "
                    f"missing {missing}"
                )

            yield state


def register_span_size(span: JsonObject) -> int:
    start: int = int(span["start"])
    end: int = int(span["end"])
    return end - start + 1


def register_count(spans: list[JsonObject]) -> int:
    return sum(register_span_size(span) for span in spans)


def largest_register_span(spans: list[JsonObject]) -> int:
    return max(
        (register_span_size(span) for span in spans),
        default=0,
    )


def lds_count(records: list[JsonObject]) -> int:
    return sum(int(record["size"]) for record in records)


def largest_lds_span(records: list[JsonObject]) -> int:
    return max(
        (int(record["size"]) for record in records),
        default=0,
    )


def allocation_names(records: list[JsonObject]) -> tuple[str, ...]:
    names: list[str] = [
        str(record["name"])
        for record in records
        if str(record["name"]) != "N/A"
    ]
    return tuple(names)


def summarize_state(state: JsonObject) -> ResourceSummary:
    regs: JsonObject = state.get("regs", {})
    sgpr_state: JsonObject = regs.get(
        "s",
        {
            "used": [],
            "free": [],
        },
    )
    vgpr_state: JsonObject = regs.get(
        "v",
        {
            "used": [],
            "free": [],
        },
    )
    lds_state: JsonObject = state["lds"]

    sgpr_used: list[JsonObject] = list(sgpr_state.get("used", []))
    sgpr_free: list[JsonObject] = list(sgpr_state.get("free", []))
    vgpr_used: list[JsonObject] = list(vgpr_state.get("used", []))
    vgpr_free: list[JsonObject] = list(vgpr_state.get("free", []))
    lds_used: list[JsonObject] = list(lds_state.get("used", []))
    lds_free: list[JsonObject] = list(lds_state.get("free", []))

    return ResourceSummary(
        sequence=int(state["sequence"]),
        source_file=str(state["source_file"]),
        source_line=int(state["source_line"]),
        source_func=str(state["source_func"]),
        sgprs_used=register_count(sgpr_used),
        sgprs_free=register_count(sgpr_free),
        sgpr_largest_free_span=largest_register_span(sgpr_free),
        vgprs_used=register_count(vgpr_used),
        vgprs_free=register_count(vgpr_free),
        vgpr_largest_free_span=largest_register_span(vgpr_free),
        lds_live_bytes=lds_count(lds_used),
        lds_free_bytes=lds_count(lds_free),
        lds_largest_free_span=largest_lds_span(lds_free),
        lds_high_water=int(lds_state["max_allocated"]),
        live_sgpr_names=allocation_names(sgpr_used),
        live_vgpr_names=allocation_names(vgpr_used),
        live_lds_names=allocation_names(lds_used),
    )


def print_summary(summary: ResourceSummary) -> None:
    source_name: str = Path(summary.source_file).name

    print(
        f"seq={summary.sequence:4d} "
        f"{source_name}:{summary.source_line} "
        f"SGPR={summary.sgprs_used:3d} "
        f"VGPR={summary.vgprs_used:3d} "
        f"LDS-live={summary.lds_live_bytes:6d}B "
        f"LDS-high={summary.lds_high_water:6d}B"
    )
    print(
        f"    largest free: "
        f"SGPR={summary.sgpr_largest_free_span:3d}, "
        f"VGPR={summary.vgpr_largest_free_span:3d}, "
        f"LDS={summary.lds_largest_free_span:6d}B"
    )
    print(f"    live SGPR: {', '.join(summary.live_sgpr_names) or '-'}")
    print(f"    live VGPR: {', '.join(summary.live_vgpr_names) or '-'}")
    print(f"    live LDS:  {', '.join(summary.live_lds_names) or '-'}")


def main() -> None:
    parser: argparse.ArgumentParser = argparse.ArgumentParser(
        description="Analyze a ROCm Super Assembler KernelTracker JSONL resource trace."
    )
    parser.add_argument("trace", type=Path)
    args: argparse.Namespace = parser.parse_args()

    summaries: list[ResourceSummary] = [
        summarize_state(state)
        for state in replay_trace(args.trace)
    ]
    if not summaries:
        raise ValueError(f"No states found in {args.trace}")

    for summary in summaries:
        print_summary(summary)

    peak_sgpr: ResourceSummary = max(
        summaries,
        key=lambda item: item.sgprs_used,
    )
    peak_vgpr: ResourceSummary = max(
        summaries,
        key=lambda item: item.vgprs_used,
    )
    peak_live_lds: ResourceSummary = max(
        summaries,
        key=lambda item: item.lds_live_bytes,
    )
    peak_lds_high_water: ResourceSummary = max(
        summaries,
        key=lambda item: item.lds_high_water,
    )

    print("\nPeaks")
    print(
        f"  SGPR: {peak_sgpr.sgprs_used} at "
        f"{peak_sgpr.source_file}:{peak_sgpr.source_line}"
    )
    print(
        f"  VGPR: {peak_vgpr.vgprs_used} at "
        f"{peak_vgpr.source_file}:{peak_vgpr.source_line}"
    )
    print(
        f"  live LDS: {peak_live_lds.lds_live_bytes} bytes at "
        f"{peak_live_lds.source_file}:{peak_live_lds.source_line}"
    )
    print(
        f"  LDS high-water address: "
        f"{peak_lds_high_water.lds_high_water} bytes at "
        f"{peak_lds_high_water.source_file}:"
        f"{peak_lds_high_water.source_line}"
    )


if __name__ == "__main__":
    main()
```

Run it with:

```sh
python3.12 analyze_trace.py traces/resource_guided_kernel.jsonl
```

### 18.5 Interpreting the trace

Use the reconstructed states to guide kernel design.

#### Identify register-pressure peaks

Find the state with the largest `sgprs_used` or `vgprs_used`. Inspect:

- `source_file`
- `source_line`
- `regs["s"]["used"]`
- `regs["v"]["used"]`

The named spans show which allocations overlap at the peak.

If load-phase registers and compute-phase registers are both live, consider:

- Moving the compute allocation later.
- Freeing load temporaries immediately after their last emitted use.
- Reusing an existing allocation when instruction dependencies permit.
- Reducing prefetch depth.
- Processing data in smaller groups.

#### Distinguish pressure from fragmentation

Total free registers do not guarantee that a contiguous allocation will fit.

For a request of 16 aligned VGPRs, inspect:

- Total free VGPR count.
- Largest contiguous free span.
- Start indices of free spans.
- Required alignment.

A trace can show many free registers split into ranges that cannot satisfy one large aligned request.

#### Review long-lived resources

Compare states across source lines and identify allocations that stay live through unrelated phases.

Examples include:

- A temporary address register surviving into compute.
- Prefetched operands surviving after conversion or LDS storage.
- Output registers allocated before their inputs are ready.
- LDS staging areas remaining allocated after their final DS operation.

Move allocations closer to first use and frees closer to the last emitted use.

#### Compare live LDS bytes with the LDS high-water address

The trace provides two distinct LDS quantities:

- `sum(lds.used[*].size)` — bytes live at a particular event.
- `lds.max_allocated` — highest exclusive LDS address ever allocated.

A kernel can have few live LDS bytes while retaining a high `max_allocated` because a previous allocation reached a high address.

Use live bytes to reason about phase overlap. Use `max_allocated` for:

```python
func.set_lds_size(lds.max_allocated)
```

#### Inspect reusable LDS gaps

The `lds.free` list shows available byte ranges. The largest free range indicates whether a new contiguous tile can fit.

When an allocation is freed, adjacent free ranges are merged. A later allocation may reuse that space if its requested size fits.

### 18.6 Full-snapshot traces

Use:

```python
diff_trace=False
```

when every JSONL line should be independently readable.

This is useful for:

- Small traces.
- Manual inspection.
- `jq`.
- Selecting one event by source line.
- Comparing complete allocator states without replay.

Example:

```sh
jq 'select(.source_line == 78) | {
  sequence,
  source_line,
  regs,
  lds
}' traces/resource_guided_kernel.jsonl
```

For larger kernels, `diff_trace=True` reduces repeated data.

### 18.7 Trace event behavior

A state is published when:

- A registered GPR allocator allocates registers.
- A registered GPR allocator frees registers.
- A registered LDS allocator allocates LDS.
- A registered LDS allocator frees LDS.
- A tracker memory-operation method publishes an access event.

Ordinary instruction emission does not publish an allocator event when it does not allocate or free a tracked resource.

The source line in an allocator event identifies the Python allocation or free operation, not necessarily an emitted assembly instruction.

### 18.8 Memory-access tracking

`KernelTracker` also provides methods for modeling selected buffer, global, and LDS operations. These methods can validate address calculations and add entries to `accesses`.

Memory-operation tracking is explicit: the kernel builder calls the corresponding tracker method beside the ROCm Super Assembler instruction.

The allocator resource trace remains useful without memory-access modeling:

```json
{
  "buffers": {},
  "accesses": []
}
```

Register and LDS state is driven directly by the registered allocators.

### 18.9 Tracker shutdown

Call:

```python
tracker.stop()
```

before leaving the kernel builder.

This closes and unlinks shared memory when viewer publication is enabled. JSONL tracing itself is appended as events are published.

---

## 19. Hazards: s_waitcnt, s_barrier and s_nop

ROCm Super Assembler emits exactly the instructions the kernel builder writes. It does not insert `s_waitcnt`, `s_barrier` or `s_nop`. Correct waits are the kernel author's responsibility.

There are two kinds of hazards:

1. A memory result is used too early. Fix with `s_waitcnt`, and with `s_barrier` for LDS shared between waves. The rocjitsu race plugin finds these, see 19.3.
2. Two instructions are too close together. Fix with `s_nop` or independent instructions in between. No tool reports these at the moment, check them by hand against the spec, see 19.4.

[samples/cdna4/hazard.py](samples/cdna4/hazard.py) has kernel `hazard` with 8 hazards (cases 1-5 need a wait or barrier, 6-8 need `s_nop`) and `hazard_fixed` with the fix for each case.

### 19.1 Where the rules are

Always read the rules in the spec of the target arch: [CDNA3](doc/machine_readable_spec/cdna3/README.md) for gfx942, [CDNA4](doc/machine_readable_spec/cdna4/README.md) for gfx950. The links below use the heading anchor from the VS Code preview: the heading text, lowercased, with punctuation removed and spaces turned into `-`. Those files get updated, so open each link and check that it still lands on the section named here. If the heading changed or the link jumps to the wrong place, fix the link in this file and in `README.md`.

| Topic | CDNA3 | CDNA4 |
|---|---|---|
| Counters `VM_CNT`, `LGKM_CNT` and their ordering | [4.4. Data Dependency Resolution](doc/machine_readable_spec/cdna3/README.md#44-data-dependency-resolution) | [4.4](doc/machine_readable_spec/cdna4/README.md#44-data-dependency-resolution) |
| `s_barrier` between waves of a workgroup | [4.3. Workgroups](doc/machine_readable_spec/cdna3/README.md#43-workgroups), [`S_BARRIER`](doc/machine_readable_spec/cdna3/README.md#s_barrier-10) | [4.3](doc/machine_readable_spec/cdna4/README.md#43-workgroups), [`S_BARRIER`](doc/machine_readable_spec/cdna4/README.md#s_barrier-10) |
| Scalar loads return out of order | [8.3. Dependency Checking](doc/machine_readable_spec/cdna3/README.md#83-dependency-checking) | [8.3](doc/machine_readable_spec/cdna4/README.md#83-dependency-checking) |
| Counters of `flat_*`, `global_*`, `scratch_*` | [10.2](doc/machine_readable_spec/cdna3/README.md#102-instructions), [10.4](doc/machine_readable_spec/cdna3/README.md#104-global), [10.5](doc/machine_readable_spec/cdna3/README.md#105-scratch) | [10.2](doc/machine_readable_spec/cdna4/README.md#102-instructions), [10.4](doc/machine_readable_spec/cdna4/README.md#104-global), [10.5](doc/machine_readable_spec/cdna4/README.md#105-scratch) |
| Wait states for SALU, VALU, VMEM, DPP, M0, VCC, EXEC | [4.5. Manually Inserted Wait States (NOPs)](doc/machine_readable_spec/cdna3/README.md#45-manually-inserted-wait-states-nops), Table 11, Table 12 | [4.5](doc/machine_readable_spec/cdna4/README.md#45-manually-inserted-wait-states-nops), Table 11, [Table 12](doc/machine_readable_spec/cdna4/README.md#table-12-trans-ops) |
| Wait states around MFMA | [7.5. Dependency Resolution: Required Independent Instructions](doc/machine_readable_spec/cdna3/README.md#75-dependency-resolution-required-independent-instructions), Table 37 | [7.6](doc/machine_readable_spec/cdna4/README.md#76-dependency-resolution-required-independent-instructions), Table 38 |
| `s_nop` | [`S_NOP`](doc/machine_readable_spec/cdna3/README.md#s_nop-0) | [`S_NOP`](doc/machine_readable_spec/cdna4/README.md#s_nop-0) |

Some tables lost cells in the markdown conversion: the `VALU Trans op` row in Table 11 ([CDNA3](doc/machine_readable_spec/cdna3/README.md#45-manually-inserted-wait-states-nops), [CDNA4](doc/machine_readable_spec/cdna4/README.md#45-manually-inserted-wait-states-nops)) has no wait count, and the MFMA tables have merged rows. Do not guess a missing number. Look it up in the original manual: [CDNA3](https://www.amd.com/content/dam/amd/en/documents/instinct-tech-docs/instruction-set-architectures/amd-instinct-mi300-cdna3-instruction-set-architecture.pdf), [CDNA4](https://www.amd.com/content/dam/amd/en/documents/instinct-tech-docs/instruction-set-architectures/amd-instinct-cdna4-instruction-set-architecture.pdf).

### 19.2 s_waitcnt rules

- Scalar loads (`s_load*`, `func.ld_*`) count on `lgkmcnt` and can return out of order. Only `lgkmcnt(0)` makes their SGPRs valid ([CDNA3 8.3](doc/machine_readable_spec/cdna3/README.md#83-dependency-checking), [CDNA4 8.3](doc/machine_readable_spec/cdna4/README.md#83-dependency-checking)).
- DS instructions count on `lgkmcnt` and return in order.
- `buffer_*` count on `vmcnt` and return in order, so `vmcnt(N)` waits for all but the last N ([CDNA3 4.4](doc/machine_readable_spec/cdna3/README.md#44-data-dependency-resolution), [CDNA4 4.4](doc/machine_readable_spec/cdna4/README.md#44-data-dependency-resolution)). A `buffer_load*` with `lds=1` counts on `vmcnt` too ([CDNA3 9.1.9](doc/machine_readable_spec/cdna3/README.md#919-memory-buffer-load-to-lds), [CDNA4 9.1.9](doc/machine_readable_spec/cdna4/README.md#919-memory-buffer-load-to-lds)).
- `global_*` and `scratch_*` count only on `vmcnt` ([CDNA3 10.4](doc/machine_readable_spec/cdna3/README.md#104-global), [10.5](doc/machine_readable_spec/cdna3/README.md#105-scratch), [CDNA4 10.4](doc/machine_readable_spec/cdna4/README.md#104-global), [10.5](doc/machine_readable_spec/cdna4/README.md#105-scratch)).
- `flat_*` count on both `vmcnt` and `lgkmcnt`, and only a wait of 0 is valid after them ([CDNA3 10.2](doc/machine_readable_spec/cdna3/README.md#102-instructions), [CDNA4 10.2](doc/machine_readable_spec/cdna4/README.md#102-instructions)).
- Wait before an instruction reads the destination of a load, and also before it overwrites that destination.
- To read LDS that another wave wrote, the writing wave waits with `lgkmcnt(0)`, then all waves pass `s_barrier`. `s_barrier` does not wait for any counter by itself ([CDNA3 `S_BARRIER`](doc/machine_readable_spec/cdna3/README.md#s_barrier-10), [CDNA4 `S_BARRIER`](doc/machine_readable_spec/cdna4/README.md#s_barrier-10)).
- After scalar stores, wait as required and call `std.scalar_writeback()`.

```python
I.s_waitcnt(lgkmcnt(0) & vmcnt(0)) # combine waits where appropriate
```

### 19.3 Finding missing waits with mirage --plugin race

Run any Python script that launches the kernel in mirage, e.g. `launch.py` or a small script with `launch_func`. The [rocjitsu README](https://github.com/ROCm/rocm-systems/tree/develop/emulation/rocjitsu) has the supported architectures and the documentation of the race detector. The emulator runs on the CPU and is slow, so launch one or a few workgroups.

```sh
/opt/rocm/bin/mirage run --profile mi350x --plugin race -- .venv/bin/python3 launch.py
```

The output has two kinds of messages:

- `[rj warn] memory-wait: ...` comes from the emulator itself, also without `--plugin race`. It prints the register, both PCs and the counter. It is printed for each wave and at most 16 times per CU, so fix the first ones and rerun to see the rest.
- `RACE ... END_RACE` comes from the race plugin. It also finds LDS races between waves. Repeated reports for the same PC are suppressed.

What `hazard` in `samples/cdna4/hazard.py` reports:

| Case | ROCm Super Assembler code | Report | Fix |
|---|---|---|---|
| 1 | `global_load_dword`, then `v_add_u32` reads its VGPR | `VGPR v8 ... read-after-write (RAW)`, `pending counters: vmcnt` | `s_waitcnt(vmcnt(0))` before the add |
| 2 | `buffer_load_dword`, then `v_mov_b32` writes the same VGPR | `VGPR v10 ... write-after-write (WAW)`, `vmcnt` | `s_waitcnt(vmcnt(0))` before the mov |
| 3 | `func.ld_int32`, then `s_add_u32` reads the SGPR | `SGPR s3 ... read-after-write (RAW)`, `lgkmcnt` | `s_waitcnt(lgkmcnt(0))` before the add |
| 4 | two `func.ld_int32` into the same SGPR | `SGPR s13 ... write-after-write (WAW)`, `lgkmcnt` | `s_waitcnt(lgkmcnt(0))` between the loads |
| 5 | `ds_write_b32`, `lgkmcnt(0)`, then `ds_read_b32` of the other wave's slot | `LDS byte 256 ... read-after-write (RAW)` | `s_barrier()` after the `lgkmcnt(0)` |

A full report for case 1:

```
RACE kernel=hazard symbol=hazard dispatch=10 type=VGPR access=read reg=8 wave=0 lane=0 wg=0,0,0 conflict=unknown
Race on VGPR v8 [workgroup (0, 0, 0), wave 0, lane 0]: read-after-write (RAW).
  Current access: read at PC 0x7f0e2d31f640.
  Conflict: load into VGPRs at PC 0x7f0e2d31f638, wave 0.
  Completion for wave 0 is not guaranteed; pending counters: vmcnt.
       PC              Instruction
  ==>  0x7f0e2d31f638  global_load_dword v8, v[4:5]  ; <-- wave 0
  ==>  0x7f0e2d31f640  v_add_u32_e32 v9, 1, v8  ; <-- wave 0 lane 0
END_RACE
```

In case 5 the writing wave already waited for its own write, so the report says `Wait requirements satisfied for this operation in wave 1` and `The detector observed no synchronization between waves 1 and 0`. More `s_waitcnt` does not fix that, only `s_barrier` does.

To find the ROCm Super Assembler line of a reported instruction, serialize the kernel to a `.s` file (`python3.12 generate_samples.py` writes `samples/gen_asm/cdna4/hazard.s`) and search for the registers. The emulator prints its own disassembly, e.g. `v_add_u32_e32 v9, 1, v8` for `v_add_u32 v9, 0x1, v8`. `func.instructions[-1].comment("...")` adds a comment to the `.s` line.

A clean run does not prove that all waits are correct. The plugin only checks races inside one workgroup, and only the code paths that ran.

### 19.4 Wait states and s_nop

The hardware does not check the dependencies in Table 11 ([CDNA3](doc/machine_readable_spec/cdna3/README.md#45-manually-inserted-wait-states-nops), [CDNA4](doc/machine_readable_spec/cdna4/README.md#45-manually-inserted-wait-states-nops)) and in the MFMA table ([Table 37](doc/machine_readable_spec/cdna3/README.md#75-dependency-resolution-required-independent-instructions) on CDNA3, [Table 38](doc/machine_readable_spec/cdna4/README.md#76-dependency-resolution-required-independent-instructions) on CDNA4). The emulator does not report them either, cases 6-8 of `hazard` produce no message. Crosscheck every instruction sequence against these tables while writing the kernel.

Some rows that apply to both CDNA3 and CDNA4:

| First instruction | Second instruction | Wait states | Table |
|---|---|---|---|
| `S_SETREG` | `S_GETREG` of the same reg | 2 | 11 |
| VALU writes VCC | `V_DIV_FMAS` | 4 | 11 |
| VALU writes SGPR | VMEM reads that SGPR | 5 | 11 |
| VALU writes VGPR | VALU DPP reads that VGPR | 2 | 11 |
| SALU writes M0 | `S_MOVEREL` | 1 | 11 |
| Non-DLops VALU writes VGPR | `V_MFMA*` reads that VGPR | 2 | 37 / 38 |
| `V_CMPX*` writes EXEC | `V_MFMA*` | 4 | 37 / 38 |

CDNA4 adds rows for `V_PERMLANE*`. The wait states after an MFMA writes its result depend on the number of passes of that MFMA, read the row for the exact instruction.

`s_nop N` inserts N + 1 wait states, N is 0 to 15 ([CDNA3 `S_NOP`](doc/machine_readable_spec/cdna3/README.md#s_nop-0), [CDNA4 `S_NOP`](doc/machine_readable_spec/cdna4/README.md#s_nop-0)). Put a comment with the table row next to it:

```python
I.v_mov_b32(mfma_a[0], thread_id_x)
I.s_nop(1)
func.instructions[-1].comment("2 wait states, CDNA4 Table 38: VALU writes VGPR, then V_MFMA reads it")
I.v_mfma_f32_16x16x16_bf16(acc_mfma, mfma_a, mfma_b, acc_mfma)
```

Table 11 ([CDNA3 4.5](doc/machine_readable_spec/cdna3/README.md#45-manually-inserted-wait-states-nops), [CDNA4 4.5](doc/machine_readable_spec/cdna4/README.md#45-manually-inserted-wait-states-nops)) allows NOPs or independent instructions. The MFMA tables allow NOPs or independent VALU instructions ([CDNA3 7.5](doc/machine_readable_spec/cdna3/README.md#75-dependency-resolution-required-independent-instructions), [CDNA4 7.6](doc/machine_readable_spec/cdna4/README.md#76-dependency-resolution-required-independent-instructions)). So prefer moving independent work between the two instructions over adding `s_nop`, e.g. VALU address math for the next iteration between a VALU that writes an MFMA input and the MFMA. An instruction is only independent if it does not touch the registers of that row and does not start a new row of the tables itself. If the spec does not make clear that the instructions in between cover the full wait, keep the `s_nop`.

### 19.5 Agent loop for writing and validating a kernel

1. Write the kernel with `CDNA3(func)` or `CDNA4(func)` and the allocators.
2. For every memory instruction, note its counter and add `s_waitcnt` before the first read or overwrite of its destination (19.2). Add `s_barrier` where waves share LDS.
3. For every instruction, check it together with the instructions before it against Table 11 ([CDNA3](doc/machine_readable_spec/cdna3/README.md#45-manually-inserted-wait-states-nops), [CDNA4](doc/machine_readable_spec/cdna4/README.md#45-manually-inserted-wait-states-nops)) and the MFMA table ([CDNA3](doc/machine_readable_spec/cdna3/README.md#75-dependency-resolution-required-independent-instructions), [CDNA4](doc/machine_readable_spec/cdna4/README.md#76-dependency-resolution-required-independent-instructions)) of the target arch (19.4). Reorder or add `s_nop`, and comment the row.
4. Run the kernel with a small grid under `mirage run --plugin race` (19.3). Fix every `memory-wait` and `RACE` message and rerun until there are none.
5. Compare the results with a host reference in a test, see `tests/`. Run `tests/run.py --rocjitsu all`, and `tests/run.py all` on a GPU if there is one.
6. Repeat step 3 for every change to the instruction order. Step 4 does not catch wait-state hazards.

---

## 20. Tests

Run the complete test suite from repository root:

```sh
python3.12 -m pytest tests/
```

With the repository virtual environment:

```sh
.venv/bin/python -m pytest tests/ -v
```

Test files include:

```text
tests/test_buffer_load_addressing.py
tests/test_debug_sections.py
tests/test_elf_roundtrip.py
tests/test_flat_sc1.py
tests/test_gpr_allocator.py
tests/test_lds_addressing.py
tests/test_lds_allocator.py
tests/test_kernel_cache.py
tests/test_naive_fp32_gemm_sample.py
tests/test_signature_to_str.py
tests/test_std_cdna3.py
tests/test_vector_add_samples.py
tests/test_encodings.py
```

### Fixtures

`tests/conftest.py` defines:

- `requires_hiprtc`
- `no_rocjitsu`

Mark GPU tests with the arch they need. A test is skipped unless the GPU arch starts with one of the given prefixes:

```python
@pytest.mark.arch("gfx950")  # gfx950 only
@pytest.mark.arch("gfx9")    # any gfx9, e.g. gfx942 and gfx950
```

Only the closest mark counts, so a mark on a test overrides the module's `pytestmark`.

`pytest --arch gfx950` fails the run if the GPU is not gfx950. Without `--arch`, a missing GPU just skips the GPU tests. General unit tests must work without a GPU.

The pytest log prints `gpu: gfx950` in the header. Each test that ran also ends with `PASSED gfx950` or `FAILED gfx950`. Skipped tests keep their skip reason.

`tests/run.py` runs the tests on the GPU of this machine, or with `--rocjitsu` in the emulator once per arch. The arch argument is required, it is `all` or one arch of `ARCHES`:

```sh
.venv/bin/python3 tests/run.py all               # GPU of this machine
.venv/bin/python3 tests/run.py gfx950            # fail if the GPU is not gfx950
.venv/bin/python3 tests/run.py --rocjitsu all    # every arch in ARCHES
.venv/bin/python3 tests/run.py --rocjitsu gfx950
.venv/bin/python3 tests/run.py --rocjitsu gfx950 -k test_uint_div   # only the tests matching the pytest -k expression
```

`ARCHES` in `tests/run.py` maps an arch to a builtin mirage profile. Section 22 describes the script.

---

## 21. Linting and Type Checking

Ruff configuration is in `pyproject.toml`.

Important settings include:

- Line length: `320`
- `superasm/gen/` excluded from lint processing
- Star-import warnings disabled for generated architecture modules

Run:

```sh
ruff check .
```

or:

```sh
make lint
```

Pyright configuration:

- Mode: `basic`
- Includes `superasm`, `samples`, `tests`, and `*.py`. For pyright, `*.py` matches the scripts next to `pyproject.toml`.
- Excludes `superasm/gen`

Run:

```sh
pyright
```

or:

```sh
make type-check
```

Use explicit type annotations for:

- Registers.
- Register arrays.
- Allocators.
- Kernarg offsets.
- LDS addresses and sizes.
- Host-side modeled addresses.
- Tracker configurations.
- Runtime grid and block dimensions.

---

## 22. Running the tests

`tests/run.py` runs the suite with the same Python that launches the script. The arch argument is required, it is `all` or one arch of `ARCHES`.

```sh
.venv/bin/python3 tests/run.py all             # GPU of this machine
.venv/bin/python3 tests/run.py gfx950          # fail if that GPU is not gfx950
.venv/bin/python3 tests/run.py --rocjitsu all  # emulator, once per arch in ARCHES
.venv/bin/python3 tests/run.py --rocjitsu gfx950
.venv/bin/python3 tests/run.py --rocjitsu gfx950 -k test_uint_div   # only the tests matching the pytest -k expression
```

`ARCHES` is the arch and its builtin mirage profile. To cover another arch, add it to `ARCHES`.

On a machine, `all` runs once on the GPU that is present. A named arch is passed to pytest as `--arch`, and the run fails if the GPU is a different arch. Without `--arch`, a missing GPU skips the GPU tests. General unit tests must still pass with no GPU. Section 20 describes the `arch` marker.

`--rocjitsu` runs `mirage run --profile <profile> --` around pytest. It takes `mirage` from `$ROCM_PATH/bin`, or from `/opt/rocm/bin` when `ROCM_PATH` is not set.

Lint and type checking stay `ruff check .` and `pyright`, or `make lint` and `make type-check`. The files those commands check come from `[tool.ruff] include` and `[tool.pyright] include` in `pyproject.toml`. Generated code under `superasm/gen/` is excluded.

Regenerate APIs and sample assembly locally when their inputs change, and review the generated diffs.

---

## 23. Agent Coding Conventions

### Do

- Use Python 3.12 syntax consistently.
- Use `CDNA3(func)` or `CDNA4(func)` as the local instruction context.
- Use `sgpr_alloc()`, `vgpr_alloc()`, `accgpr_alloc()`, and `ttmpgpr_alloc()`.
- Use `LdsAllocator` for LDS layout.
- Allocate ABI-provided registers first and document their purpose.
- Keep kernarg declaration order synchronized with runtime launch order.
- Add explicit type annotations.
- Give allocator resources descriptive names.
- Scope temporary allocations with `with` or free them explicitly.
- Treat freed allocations as invalid.
- Emit `I.s_endpgm()` explicitly.
- Call `func.set_lds_size(lds.max_allocated)` for allocator-managed LDS.
- Verify generated instruction signatures before writing calls.
- Add or update pytest coverage.
- Gate GPU-dependent tests with `@pytest.mark.arch`.
- Keep standard-library helpers explicit about every consumed resource.
- Use `publish_to_viewer=False` for non-interactive tracker runs.
- Use KernelTracker traces to review resource lifetimes and fragmentation.
- Check instruction sequences against [CDNA3 4.5](doc/machine_readable_spec/cdna3/README.md#45-manually-inserted-wait-states-nops) and [7.5](doc/machine_readable_spec/cdna3/README.md#75-dependency-resolution-required-independent-instructions), or [CDNA4 4.5](doc/machine_readable_spec/cdna4/README.md#45-manually-inserted-wait-states-nops) and [7.6](doc/machine_readable_spec/cdna4/README.md#76-dependency-resolution-required-independent-instructions), see section 19.
- Run new kernels under `mirage run --plugin race`, see section 19.3.
- Run Ruff, Pyright, and pytest before completing a change.

### Do not

- Do not edit generated files directly.
- Do not hand-pick ordinary SGPR or VGPR indices in new kernels.
- Do not use an allocation after `.free()` or context-manager exit.
- Do not mutate operands after recording an instruction.
- Do not rely on implicit termination in new kernel builders.
- Do not silently promote instruction encodings.
- Do not hide register or LDS allocation inside standard-library helpers.
- Do not assume a GPU is present.
- Do not validate kernels under `python -O`.
- Do not add heavy dependencies to the core package.
- Do not rename public APIs without accounting for downstream users.

---

## 24. Change-Specific Verification

### Changing an instruction signature

Inspect:

```text
superasm/encoding/generic.py
superasm/encoding/cdna3.py
superasm/encoding/cdna4.py
generate_isa.py
superasm/gen/
tests/test_encodings.py
```

Then run:

```sh
python3.12 generate_isa.py
ruff check .
pyright
python3.12 -m pytest tests/
```

### Changing register behavior

Inspect:

```text
superasm/regs.py
superasm/std/gpr_allocator.py
superasm/analysis/gfx9_func_finalize.py
superasm/experimental/kernel_tracker.py
superasm/experimental/shm_interface.py
tests/test_gpr_allocator.py
```

Verify:

- Inclusive `RegFile` slicing.
- `RegArray` monotonicity.
- Allocation alignment.
- Poisoning after free.
- Free-range merging.
- Allocator callback state.
- Final register counts.

### Changing LDS behavior

Inspect:

```text
superasm/std/lds_allocator.py
superasm/experimental/kernel_tracker.py
superasm/experimental/shm_interface.py
tests/test_lds_allocator.py
tests/test_lds_addressing.py
samples/cdna4/resource_tracking.py
```

Verify:

- Byte ranges are half-open.
- Freed fragments merge correctly.
- `max_allocated` remains a high-water address.
- Pinned allocations preserve requested addresses.
- Tracker callbacks receive current free and used lists.
- Metadata receives the final high-water address.

### Changing tracker serialization

Inspect:

```text
superasm/experimental/kernel_tracker.py
superasm/experimental/shm_interface.py
superasm/experimental/kernel_viewer_server.py
superasm/experimental/viewer_framework.py
samples/cdna4/resource_tracking.py
```

Verify:

- The first diff-trace event is a complete state.
- Recursive dictionary diffs replay correctly.
- Lists replace previous lists.
- Register endpoints remain inclusive.
- LDS records remain start-plus-size byte ranges.
- Source file, line, and function identify the allocator operation.
- Register and LDS names survive serialization.
- Full and diff traces reconstruct equivalent states.

### Changing runtime argument handling

Inspect:

```text
superasm/function.py
superasm/amdhsa.py
superasm/kerneldesc.py
superasm/rtc/build_utils.py
superasm/rtc/program.py
```

Verify:

- Kernarg sizes.
- Kernarg offsets and padding.
- Pointer versus by-value classification.
- Runtime argument order.
- Total `kernarg_segment_size`.

### Changing debug information

Inspect:

```text
superasm/debuginfo.py
superasm/asmfile.py
superasm/dwarf.py
tests/test_debug_sections.py
tests/test_elf_roundtrip.py
```

### Changing samples

Inspect:

```text
samples/
generate_samples.py
samples/gen_asm/
tests/test_vector_add_samples.py
tests/test_naive_fp32_gemm_sample.py
```

Regenerate with:

```sh
python3.12 generate_samples.py
```

---

## 25. Quick Reference

| Task | Location |
|---|---|
| Kernel recording context | `superasm/function.py` |
| Kernel decorators and `KernelFile` | `superasm/kernel.py` |
| Instruction representation | `superasm/instruction.py` |
| Operand types | `superasm/operands.py` |
| Register types and files | `superasm/regs.py` |
| Register finalization | `superasm/analysis/gfx9_func_finalize.py` |
| SGPR/VGPR/AGPR/TTMP allocation | `superasm/std/gpr_allocator.py` |
| LDS allocation | `superasm/std/lds_allocator.py` |
| CDNA3 instruction macros | `superasm/std/cdna3/lib.py` |
| CDNA3 buffer descriptors | `superasm/std/cdna3/mubuf.py` |
| CDNA4 instruction macros | `superasm/std/cdna4/lib.py` |
| CDNA4 buffer descriptors | `superasm/std/cdna4/mubuf.py` |
| Generated CDNA3 API | `superasm/gen/cdna3_isa.py` |
| Generated CDNA4 API | `superasm/gen/cdna4_isa.py` |
| Handwritten CDNA3 signatures | `superasm/encoding/cdna3.py` |
| Handwritten CDNA4 signatures | `superasm/encoding/cdna4.py` |
| ISA generation | `generate_isa.py` |
| Sample generation | `generate_samples.py` |
| Runtime build helpers | `superasm/rtc/build_utils.py` |
| Runtime program/module/function | `superasm/rtc/program.py` |
| HIP utilities | `superasm/rtc/hip_utils.py` |
| Kernel resource tracker | `superasm/experimental/kernel_tracker.py` |
| Tracker state schema | `superasm/experimental/shm_interface.py` |
| Tracker example | `samples/cdna4/resource_tracking.py` |
| Development loop example | `samples/gemm_tile.py`, kernels in `samples/cdna3/gemm_tile.py`, `samples/rdna3_5/gemm_tile.py`, `samples/cdna4/gemm_tile.py` |
| Time a kernel region per wave | `samples/cdna3/memrealtime.py` |
| CDNA3 samples | `samples/cdna3/` |
| CDNA4 samples | `samples/cdna4/` |
| Tests | `tests/` |
| Run tests on a GPU or in rocjitsu | `tests/run.py` |
| Machine-readable specification | `doc/machine_readable_spec/` |
| ISA XML and encoding notes | `isa/amdgpu_isa_cdna3.xml`, `isa/amdgpu_isa_cdna4.xml`, `isa/cdna3/`, `isa/cdna4/` |

---

## 26. Before Submitting a Change

From the repository root:

```sh
python3.12 -m pip install -e ".[rtc,test,dev,experimental,samples]"

ruff check .
pyright
.venv/bin/python3 tests/run.py all
```

`tests/run.py all` uses the GPU of this machine. Add `--rocjitsu` to run the same suite in the emulator, see section 22. `python3.12 -m pytest tests/` runs the suite directly and skips GPU tests when no GPU is present.

When generated APIs change:

```sh
python3.12 generate_isa.py
```

When samples or generated assembly change:

```sh
python3.12 generate_samples.py
```

Before finalizing:

- Review all generated diffs.
- Confirm every referenced path exists.
- Confirm examples use current imports and signatures.
- Confirm kernel builders explicitly emit `s_endpgm`.
- Confirm register and LDS lifetimes are correct.
- Confirm kernarg metadata matches launch arguments.
- Confirm GPU-dependent tests are gated appropriately.
- Confirm general tests work without a GPU.
- Inspect KernelTracker peaks when a change materially affects register or LDS usage.

---

## 27. Development Loop

1. Write the kernel with ROCm Super Assembler.
2. Build it. Read its registers and its LDS in the trace of the `KernelTracker`.
3. Launch it in rocjitsu or on a GPU. Compare the output with a host reference.
4. Remove the hazards. The race plugin of rocjitsu finds a missing `s_waitcnt` or `s_barrier`. No tool finds missing wait states, so an LLM agent scans the instruction order.
5. Measure the time on a GPU. Use rocprofv3 to find where the time goes.
6. Change one thing. Start again at step 2.

Steps 1 to 4 need no GPU. Step 5 needs hardware: the times of the emulator are not the times of a GPU.

[samples/gemm_tile.py](samples/gemm_tile.py) is a sample that uses these tools.

### 27.1 Tools

| Tool | What you get | GPU | Where to read |
|---|---|---|---|
| ROCm Super Assembler | The kernel as Python code, its `.s` file, the build and the launch | no | sections 7 to 16 |
| Python debugger | A stop at any line that emits an instruction. `v.print_used()` and `v.print_free()` print the registers. `func.instructions[-1]` is the last instruction | no | sections 11, 17 |
| `KernelTracker` | The live registers and the live LDS after every alloc and free, with the Python line | no | section 18, 27.2 |
| rocjitsu: `mirage run` | A launch on an emulated GPU | no | [README.md](README.md#debugging) |
| rocjitsu: `mirage run --gdb` | ROCgdb in the kernel: breakpoints, steps by Python line, the registers of a wave | no | [README.md](README.md#debugging) |
| rocjitsu: `mirage run --plugin race` | A missing `s_waitcnt` or `s_barrier` | no | 19.3 |
| Hazard scan by an LLM agent | Missing wait states (`s_nop`) | no | 19.4, 27.3 |
| `bench` in `superasm/rtc/hip_utils.py` | The time of a launch | yes | |
| `std.memrealtime_region` | The time of a region of the kernel, per wave | yes | [samples/cdna3/memrealtime.py](samples/cdna3/memrealtime.py) |
| rocprofv3 | The time per kernel and per instruction, the waves on a CU, hardware counters | yes | 27.4 |

### 27.2 KernelTracker

Section 18 has the API, the format of the trace and a script that prints the peaks. This section is about the work with the trace.

- The build of the kernel writes the trace. A launch is not necessary. Read the trace before the first launch and after every change.
- Use `publish_to_viewer=False` and `diff_trace=False`. Then every line of the trace is a full state, and `grep '"source_line": 82,'` finds the states of a Python line.
- Make each value that sets the layout a parameter of the kernel function: tile size, chunk size, number of buffers, waves of a workgroup. Then one script builds every layout and prints its VGPRs and its LDS. An allocator assert shows a layout that does not fit.
- Give every allocation a name with its index, e.g. `f"v_A[{i}]"`. The allocations of one list comprehension have the same source line. Only the name tells them apart.
- The trace has the allocators only. It does not have the pending loads, the wait counts or the time. A kernel can use fewer registers and be slower.
- The register counts in the kernel metadata come from the instructions, not from the allocators (section 11).

If the VGPRs are the limit:

- Start at the line with the highest VGPR index. Look for names that are live there, but that no instruction near that line uses. Allocate them later or free them after their last use. Examples are address temporaries and registers that stage data for LDS.
- If every load has its own registers, use a few sets of registers in turn.
- If the highest index is above the number of live VGPRs, there are holes. Free earlier, or allocate the long-lived registers first.
- A `buffer_load*` with `lds=1` writes to LDS. It needs no registers that stage the data.
- `samples/cdna3/read_lds.py` takes AccVGPRs when `v.num_free()` is too low.
- 27.5 has the techniques that make room for a larger tile.
- The free VGPRs at the line of the hot loop are the budget for a change. Examples: more accumulators for a larger tile, more pending loads, a second set of operand registers so that the loads of the next step overlap with the arithmetic of this step. Read the number before you plan the change. `v.num_free()` gives it during the build.

If the LDS is the limit:

- `lds.max_allocated` is the LDS that the kernel reserves. If it is above the live bytes, there are gaps, padding, or freed LDS without a new user. `lds.free` has the ranges.
- A few parameters set the LDS, e.g. the chunk size and the number of buffers. Print the LDS of every layout before a launch. The allocator assert `Failed to find contiguous memory range for ... bytes` is the hard limit.
- Two phases of a kernel can use the same LDS. Free the LDS of the first phase before the second phase allocates.
- The LDS of a workgroup changes the number of workgroups that run on a CU at the same time. rocprofv3 shows that number (27.4). More workgroups on a CU are not always faster. Measure both layouts.

### 27.3 Hazard scan by an LLM agent

No tool reports missing wait states (19.4). So scan the kernel for them:

1. Serialize the kernel to a `.s` file.
2. Read the wait state tables of the target arch (19.1).
3. For every instruction of the `.s` file, check the instructions before it against the tables. In a loop, the last instructions of the body come before the first ones.
4. Report every pair with too few instructions in between: the two lines of the `.s` file and the entry of the table.
5. Fix the Python code with a reorder or an `s_nop`. Scan again after every reorder.

`tests/test_hazards.py` has one kernel per hazard, with the two instructions and the wait states. `tests/run_hazards.py` runs every kernel with 0, 1, 2, ... wait states on a GPU.

### 27.4 rocprofv3

```sh
/opt/rocm/bin/rocprofv3 --kernel-trace --stats -S -d prof -- .venv/bin/python3 launch.py                    # time per kernel
/opt/rocm/bin/rocprofv3 --att --kernel-include-regex <kernel name> -d att -- .venv/bin/python3 launch.py   # time per instruction
/opt/rocm/bin/rocprofv3 --pmc <counters> --kernel-trace --output-format csv -d pmc -o out -- .venv/bin/python3 launch.py
```

- Use a new directory for every capture.
- `--att` writes `att/stats_*.csv`. It has one row per instruction with `Hitcount`, `Latency`, `Stall`, `Idle` and `Source`. Build the kernel with `DbgOptions.EmitDwarfDebugLineInfo`, then `Source` is the Python line.
- An `s_waitcnt` with the highest `Latency`: the wave waits for memory. Request the load earlier, do other work before the wait, or wait once for several loads (19.2).
- `att/ui_output_*/occupancy.json` has the waves that run on a CU.
- `--pmc` writes the counters per launch to `pmc/out_counter_collection.csv`. `rocprofv3 -L` lists the counters of the GPU.
- `rocprofv3 --help` has the other options.

### 27.5 Registers and LDS for a larger tile

A workgroup with a tile of `wg_m` x `wg_n` elements of C loads `(wg_m + wg_n) * k` elements of A and B for `2 * wg_m * wg_n * k` FLOP. So a larger tile loads fewer elements per FLOP. It needs more registers per wave and more LDS per workgroup. This section has the techniques that make room.

Every technique can have a cost: more instructions, more waits, or less overlap of loads with arithmetic. Use a technique when the registers or the LDS are the limit of the tile. A larger tile is not always faster, and a kernel with fewer registers is not always faster. Measure on a GPU before and after the change (27.4).

More registers per wave and more LDS per workgroup can lower the occupancy. That is the number of waves that run on a CU at the same time. The waves on a SIMD share its VGPRs, and AccVGPRs count as VGPRs. The workgroups on a CU share its LDS. With a lower occupancy, fewer waves can run while one wave waits for memory. So a larger tile can be slower. [Occupancy explained](https://gpuopen.com/learn/occupancy-explained/) describes this, its numbers are for RDNA. rocprofv3 `--att` writes the waves on a CU to `occupancy.json` (27.4). Read it before and after the change.

The limits:

- A wave has at most 256 VGPRs and 256 AccVGPRs ([CDNA3 3.6.4](doc/machine_readable_spec/cdna3/README.md#364-vgpr-allocation-and-alignment), [CDNA4 3.6.4](doc/machine_readable_spec/cdna4/README.md#364-vgpr-allocation-and-alignment)).
- An allocation of registers or of LDS is one contiguous range. Both allocators take the smallest free range that fits. The assert of a failed register allocation says `Insufficient` or `Fragmented`.
- The register counts of the kernel come from the highest index that an instruction uses (section 11). The LDS size is `lds.max_allocated` (section 12).

#### Rules for every allocation

- Allocate the registers and the LDS blocks with the longest life first. The short-lived ones are then next to the free range, and a free joins it.
- Keep every life as short as possible: allocate before the first use, free after the last use.
- A function that emits code takes its input registers, its output registers and its LDS blocks as parameters. It does not allocate and it does not free. Then every alloc and free is in the kernel body, and a call shows the data that it reads and writes. When a function no longer takes a register, the kernel body shows where the free of that register can move to.

```python
def read_block(I: CDNA4, v_dst: VRegs | AccRegs, v_lds_addr: VReg, lds_tile: Lds, block: int) -> None:
    """v_dst = block of the tile in LDS."""
    I.ds_read_b128(v_dst[:4], v_lds_addr, lds_tile[block])
    I.ds_read_b128(v_dst[4:], v_lds_addr, lds_tile[block] + 64)

with v.alloc(8, align=4, name="v_B") as v_B:
    read_block(I, v_B, v_B_lds, lds_B, 0)
    I.s_waitcnt(lgkmcnt(0))
    I.v_mfma_f32_16x16x128_f8f6f4(a_C, v_A, v_B, a_C, cbsz=MatrixFormat.FP8_E4M3, blgp=MatrixFormat.FP8_E4M3)
```

#### Find a technique in the trace

Register `s`, `v`, `a` and `lds` with the `KernelTracker` (27.2). An event has the Python line of its alloc or free. With the rules above, these lines are in the kernel body in the order of the phases. An alloc in a function has the same line for every call.

Read the state at the line of the peak, or at the line of the failed allocation:

| The state shows | Technique |
|---|---|
| A name is live, but no instruction from this line on uses it | 1 |
| `lds.max_allocated` is above the sum of `lds.used` in every state | 1 |
| An address register is live from the first state to the last one, and few instructions use it | 2 |
| Two names have the same kind of data, one for this step and one for the next step | 3 |
| One of `regs["v"]` and `regs["acc"]` is full, the other one has free ranges | 4 |
| The free ranges of `regs["v"]` have the registers of the request, but no range is large enough | 5 |
| The same for `lds.free` | 6 |
| A name is live and this phase does not use it, but a later phase does. `lds.free` has room | 7 |

After the change, build again. Compare the highest index, `lds.max_allocated` and the names at the peak with the trace before.

#### 1. Reuse by lifetime

A phase frees its registers and its LDS at its end. The next phase gets the same ranges.

```python
v_load: VRegs = v.alloc(16, align=4, name="v_load")
lds_in: Lds = lds.alloc(element_size=1024, elements=16, name="lds_in")
# phase 1 with v_load and lds_in
v.free(v_load)
I.s_waitcnt(lgkmcnt(0))
I.s_barrier() # every wave has its data from lds_in
lds_in.free()
v_acc: VRegs = v.alloc(16, align=4, name="v_acc") # the registers of v_load
lds_out: Lds = lds.alloc(element_size=1024, elements=16, name="lds_out") # the bytes of lds_in
```

The waves of a workgroup share LDS. Before the first write to a range with a new owner, every wave waits for its reads of the old data and passes an `s_barrier` (19.2).

Trade-off: the registers cost no instruction. An LDS range with a new owner costs that `s_waitcnt` and that `s_barrier`. At an `s_barrier`, a wave waits until all waves of the workgroup are there.

#### 2. Compute an address again

Do not keep many address SGPRs and VGPRs for the whole kernel. Keep the few registers that they come from, e.g. the thread id. Compute an address before its use and free it after it.

```python
with v.alloc(name="v_C_addr") as v_C_addr:
    I.v_lshlrev_b32(v_C_addr, 2, v_tid)
    I.buffer_store_dword(v_result, v_C_addr, s_C_buf, 0, offen=1)
```

Trade-off: the instructions of the address run at every use, not once. In a loop they run in every iteration. A VALU that writes an SGPR needs 5 wait states before a VMEM instruction reads that SGPR (19.4).

#### 3. No second set of registers for the next step

A kernel can have two sets of operand registers. The MFMAs of this step read one set. The `ds_read` for the next step goes to the other set while these MFMAs run. Then the two sets change roles. That takes twice the operand registers.

With one set, the `ds_read` for the next step follows the last MFMA that takes the old data of the registers.

```python
read_block(I, v_A[0], v_A_lds, lds_A[0], 0)
read_block(I, v_A[1], v_A_lds, lds_A[1], 0)
read_block(I, v_B, v_B_lds, lds_B, 0)
for step in range(1, steps + 1):
    I.s_waitcnt(lgkmcnt(0))
    I.v_mfma_f32_16x16x128_f8f6f4(a_C[0], v_A[0], v_B, a_C[0], cbsz=MatrixFormat.FP8_E4M3, blgp=MatrixFormat.FP8_E4M3) # the last use of v_A[0]
    if step < steps:
        read_block(I, v_A[0], v_A_lds, lds_A[0], step) # overlaps with the next MFMA
    I.v_mfma_f32_16x16x128_f8f6f4(a_C[1], v_A[1], v_B, a_C[1], cbsz=MatrixFormat.FP8_E4M3, blgp=MatrixFormat.FP8_E4M3) # the last use of v_A[1] and v_B
    if step < steps:
        read_block(I, v_A[1], v_A_lds, lds_A[1], step)
        read_block(I, v_B, v_B_lds, lds_B, step)
```

Trade-off: less overlap. With two sets, a `ds_read` for the next step overlaps with all MFMAs of this step. With one set, it overlaps only with the instructions between it and the next `s_waitcnt`. In the sample, the `ds_read` to `v_A[1]` and `v_B` overlap with no MFMA. If the data is not there in time, the wave waits at the `s_waitcnt`. rocprofv3 `--att` shows that wait (27.4). Keep the second set if the registers are not the limit.

#### 4. VGPRs or AccVGPRs

- Every operand of an MFMA can be in VGPRs or in AccVGPRs. C and the result are in the same file ([CDNA3 7.1](doc/machine_readable_spec/cdna3/README.md#71-matrix-fused-multiply-add-mfma), [CDNA4 7.1](doc/machine_readable_spec/cdna4/README.md#71-matrix-fused-multiply-add-mfma)).
- The data of `buffer_*`, `global_*` and `ds_*` loads and stores can be in both files. The generated signatures have `Sequence[VReg] | Sequence[AccReg]` there.
- Other VALU instructions take VGPRs only. `v_accvgpr_read_b32` and `v_accvgpr_write_b32` copy a register between the files.

So an operand that comes from memory or from LDS can be in the file that has room. Select the allocator by the layout or by the free registers. The code after it takes both types:

```python
va_B: VRegs | AccRegs = a.alloc(8, align=4, name="a_B") if a.num_free() >= 8 else v.alloc(8, align=4, name="v_B")
read_block(I, va_B, v_B_lds, lds_B, 0)
I.s_waitcnt(lgkmcnt(0))
I.v_mfma_f32_16x16x128_f8f6f4(a_C, v_A, va_B, a_C, cbsz=MatrixFormat.FP8_E4M3, blgp=MatrixFormat.FP8_E4M3)
```

`num_free()` is the sum of all free ranges, not the largest range.

Trade-off: no instruction for an operand that only loads, stores and MFMAs take. A value in AccVGPRs that another VALU instruction reads costs one `v_accvgpr_read_b32` per register, so keep such a value in VGPRs. This technique does not change the sum of the two files. It helps when one file is full.

#### 5. Move live registers

A live allocation between two free ranges splits them. Move it to one of them. Its old registers then join the free ranges on both sides.

```python
# v_x is live between two free ranges of 48 VGPRs. v.alloc(64) fails with Fragmented
v_x_new: VRegs = v.alloc(len(v_x), align=4, name="v_x") # in one of the two ranges
for i in range(len(v_x)):
    I.v_mov_b32(v_x_new[i], v_x[i])
v.free(v_x)
v_x = v_x_new
v_C: VRegs = v.alloc(64, align=4, name="v_C")
```

- Trade-off: one VALU instruction per register. Put the moves between the request of a `buffer_load` or `ds_read` and its `s_waitcnt`. The wave waits there anyway. Without such a place, the moves add time.
- Wait for a pending load to a register before the move (19.2). An MFMA reads a moved register after 2 wait states (19.4).
- `v_accvgpr_mov_b32` moves an AccVGPR.
- A loop takes the same registers in every iteration. Move before the loop or after it.

#### 6. Move a live LDS block

The same for LDS. Every thread copies its part of the block. `v_tid_x16` is the thread id in the workgroup * 16.

```python
# lds_x is live between two free ranges of 4096 bytes. An allocation of 8192 bytes fails
lds_x_new: Lds = lds.alloc(element_size=lds_x.element_size, elements=lds_x.elements, name="lds_x") # in one of the two ranges
with v.alloc(4, align=4, name="v_copy") as v_copy:
    for offset in range(0, len(lds_x), workgroup_size * 16): # a thread copies 16 bytes per ds_read_b128
        I.ds_read_b128(v_copy, v_tid_x16, lds_x.start + offset)
        I.s_waitcnt(lgkmcnt(0))
        I.ds_write_b128(v_tid_x16, v_copy, lds_x_new.start + offset)
I.s_waitcnt(lgkmcnt(0))
I.s_barrier() # every wave has copied its part
lds_x.free()
lds_x = lds_x_new
lds_big: Lds = lds.alloc(element_size=4096, elements=2, name="lds_big")
```

Before the copy, every wave has written its data to `lds_x` and passed an `s_barrier`.

Trade-off: a `ds_read`, an `s_waitcnt` and a `ds_write` per 16 bytes of a thread, and one more `s_barrier`. Move a block once, outside the loops.

#### 7. Registers to LDS and back

A phase needs more registers than the wave has free. Write registers that this phase does not use to LDS and free them. Allocate the larger range and emit the phase. Then free the range and read the registers back.

```python
# the phase needs 16 contiguous VGPRs. v_keep has 8 VGPRs next to the free range
lds_keep: Lds = lds.alloc(element_size=workgroup_size * 16, elements=len(v_keep) // 4, name="lds_keep")
for i in range(len(v_keep) // 4):
    I.ds_write_b128(v_tid_x16, v_keep[i * 4:i * 4 + 4], lds_keep[i])
I.s_waitcnt(lgkmcnt(0)) # the data is in LDS
v.free(v_keep)
v_C: VRegs = v.alloc(16, align=4, name="v_C")
# the phase with v_C
v.free(v_C)
v_keep = v.alloc(8, align=4, name="v_keep")
for i in range(len(v_keep) // 4):
    I.ds_read_b128(v_keep[i * 4:i * 4 + 4], v_tid_x16, lds_keep[i])
I.s_waitcnt(lgkmcnt(0))
lds_keep.free()
```

- A thread reads only the bytes that it wrote, so the waves need no `s_barrier`.
- A register takes 4 bytes of LDS per thread.
- An SGPR goes through a VGPR: `v_mov_b32` before a `ds_write_b32`, `v_readfirstlane_b32` after the `ds_read_b32`. Check the wait states after a VALU that writes an SGPR (19.4).
- If the kernel can compute the value again, use technique 2.
- Trade-off: a `ds_write` and a `ds_read` per 4 registers, two `s_waitcnt`, and the LDS of the registers. Do it once around a phase, not in a loop.
