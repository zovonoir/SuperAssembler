<!-- Copyright Advanced Micro Devices, Inc. -->
<!-- SPDX-License-Identifier: MIT -->

[![License](https://img.shields.io/github/license/ROCm/superassembler.svg?style=flat)](LICENSE)

# ROCm Super Assembler
ROCm Super Assembler is a AMDGPU ISA Macro Assembly Language for Python targeting the LLVM AMDGPU backend and is based on the machine readable ISA [spec](https://github.com/GPUOpen-Tools/isa_spec_manager/blob/main/documentation/spec_documentation.md).

*Currently supported architectures:*
* [CDNA3](isa/cdna3) [Machine Readable Specification](doc/machine_readable_spec/cdna3/README.md)
* [CDNA4](isa/cdna4) [Machine Readable Specification](doc/machine_readable_spec/cdna4/README.md) [Instruction Syntax](https://github.com/ROCm/amdgpu-isa-spec) (gfx950: instructions by encoding, operands, modifiers)

CDNA5 is coming soon, RDNA support is on the roadmap.
ROCm Super Assembler is currently tested against ROCm 10.3 and this is the recommended minimum version supported currently.

**中文资料：** [CDNA3 / CDNA4 阅读导引与完整中文文档](doc/README.zh-CN.md)。

![ROCm Super Assembler KernelTracker Demo](/doc/demo_short.gif)

## Features
* Python based macro assembly syntax for complex kernel designs and code sharing between host and gpu code
* ISA operand type-checking and Python-based linting of kernel code
* Debug codegen *and* kernel via ROCgdb in the same session (ROCm Super Assembler emits DWARF debug-info).
* Execute .py assembly kernels directly via rocm-bindings-hip.
* Register & LDS allocator helpers
  * Precise hardware resource tracing (KernelTracker)
* Growing standard library

> [!NOTE]
> This is an development project and subject to change: APIs are still evolving and kernels might have to be adapted and rewritten. It is recommended to use tagged releases. The project is currently tested on Ubuntu 24.04 only. A new backend for ISA bindings generation is in development and will likely require some adjustments on the kernel side.

ROCm Super Assembler has two components:
* Assembly *generation* (superasm/ & superasm/gen/)
* *Runtime* (superasm/rtc) for execution.

There are two styles to write kernels: `@kernel` and `@kernel_ret` decorator for 'inline' kernels or `KernelFile` for 'whole-file-kernels'.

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

To start writing kernels, simply include the ISA you are targeting:
```py
from superasm.gen.cdna4_isa import * # << generated python interface for CDNA4, imports @kernel, SReg, VReg, AccReg, lgkmcnt, vmcnt ... basic needs for kernel dev
from superasm.gen.cdna4_regs import m0, vcc # generated register files and special registers (shared globally, prefer using gpr_allocator)
from superasm.std.gpr_allocator import sgpr_alloc, vgpr_alloc
from superasm.std.lds_allocator import LdsAllocator
from superasm.std.cdna4.lib import StdLib

@kernel(dbg_options = DbgOptions.EmitDwarfDebugLineInfo)
def my_first_superasm_kernel(func: Function, do_thing: bool):
    I = CDNA4(func) # local instruction recording context
    std = StdLib(func) # instruction macros
    s = sgpr_alloc()
    v = vgpr_alloc()
    lds = LdsAllocator(160*1024, 64)

    kargptr = s.alloc(2)
    bid = s.alloc(1)
    mubuf_a = s.alloc(4, align=4)

    tid = v.alloc()

    I.s_load_dwordx4(mubuf_a, kargptr, 0)
    I.s_waitcnt(lgkmcnt(0)) # wait for mubuf_a ready

    if do_thing: # use build time arguments
        with s.alloc() as tmp:
            I.s_mov_b32(tmp, m0)
            std.s_add_u64_u32(vcc, vcc, tmp)
    
    # your kernel code here

    I.s_endpgm()
    func.set_lds_size(lds.max_allocated) # if lds.alloc(...) was used
```

ROCm Super Assembler automatically fills out `.amdhsa_kernel` and `.amdgpu_metadata` blocks. Use the *func: Function* parameter passed to the kernel function to change other HSA kernel func.metadata and func.codeobject, or use `superasm.kerneldesc` and `superasm.amdhsa` helpers.

To generate the code, use the `serialize()` of the `@kernel` builder:

```py
with open(file="path/to/my_first_superasm_kernel.s", mode="w+") as asmfile:
    my_first_superasm_kernel(do_thing=True).serialize(output=asmfile)
```

This produces a standard LLVM compatible AMDHSA (HASCO) source file that can be assembled using clang or llvm-mc:

```sh
/opt/rocm/bin/amdclang++ -ggdb3 -x assembler -target amdhsa-amd-amdgcn --offload-arch=gfx950 path/to/my_first_superasm_kernel.s
```

See [resource_tracking.py](samples/cdna4/resource_tracking.py) sample to learn how to emit resource allocation traces for use with agents. Here is the minimal setup:

```py
from superasm.gen.cdna4_isa import *
from superasm.std.lds_allocator import LdsAllocator, Lds
from superasm.std.gpr_allocator import sgpr_alloc, vgpr_alloc # accgpr_alloc if using acc regs
from superasm.experimental.kernel_tracker import KernelTracker, LDSConfig, VMemConfig
ldscfg = LDSConfig.cdna4()
vmemcfg = VMemConfig.cdna4()

@kernel(workgroup_size=64)
def my_tracked_kernel_wv1(func: Function):
    I = CDNA4(func) # instruction recording context
    # resource managers:
    s = sgpr_alloc()
    v = vgpr_alloc()
    lds = LdsAllocator(size=ldscfg.size, banks=ldscfg.banks)

    # create tracker and register resource managers
    T = KernelTracker(
        kernel_tag=func.get_name(),
        lds_config=ldscfg, # arch specific addressing mode
        vmem_config=vmemcfg, # arch specific addressing mode
        publish_to_viewer=False, # False for Agents, they don't need the GUI. True streams to the kernel viewer.
        diff_trace=True, # full trace or only diff per last event
        jsonl_trace_path=f"{func.get_name()}.jsonl" # target path for the instruction / resource trace
        ) 
    T.register_gpr_allocator(s) # register scalar reg allocations
    T.register_gpr_allocator(v) # register vector reg allocations
    # T.register_gpr_allocator(acc) register accgpr allocations if using accgpr_alloc()
    T.register_lds_allocator(lds)

    # kernel code using s.alloc()/free(), v.alloc()/free(), lds.alloc()/free() etc

    I.s_endpgm()
    func.set_lds_size(lds.max_allocated)
    T.stop()
```

This will populate `my_tracked_kernel_wv1.jsonl` for tracing hardware resourcers per ROCm Super Assembler kernel line.

## Install Package

```sh
git clone https://github.com/ROCm/superassembler.git

# (optional) install rocm-bindings-hip for use of rtc components
pip install -r superassembler/rtc-requirements.txt
# (optional) install numpy, ml_dtypes etc used in the samples
pip install -r superassembler/sample-requirements.txt
# (optional) install nicegui, plotly etc. used in superasm.experimental
pip install -r superassembler/experimental-requirements.txt

# install for kernel development:
pip install superassembler/

# OR:

# install for superasm development
pip install -e "superassembler/[rtc,test,dev,experimental,samples]"
```

Or

```sh
pip install git+https://github.com/ROCm/superassembler.git
```

NOTE: Do not build kernels under `python -O` as this will disable ROCm Super Assembler asserts for reporting malformed assembly. Only after kernel design is ready and verified you can run ROCm Super Assembler code-gen under `python -O` to speed up code-gen a little. ROCm Super Assembler is mainly for kernel design and currently does not focus on code-gen performance.

## Design Philosophy: ISA-faithful encoding

ROCm Super Assembler enforces the operand constraints of each ISA encoding format directly. It does **not** perform automatic encoding selection or operand swapping — unlike SP3 or clang/llvm-mc, which silently promote instructions to wider encodings (e.g. VOPC → VOP3A) when operands don't fit.

This is intentional: ROCm Super Assembler gives kernel authors explicit control over instruction encoding and code size. If an operand doesn't fit in a given encoding slot, ROCm Super Assembler will reject it at generation time rather than silently emitting a different (larger) encoding.

For example, VOPC instructions restrict `vsrc1` to VGPRs only. Passing a literal constant or SGPR as `vsrc1` will fail, even though clang would accept it by promoting to VOP3A. The correct approach is to either:
- **Swap operands** to place the literal in `src0` (and use the reverse comparison if needed), or
- **Use the explicit VOP3 encoding** (`_e64` suffix), which accepts the full operand range in all source slots.

## Debugging

To emit DWARF debug information, pass `dbg_options=DbgOptions.EmitDwarfDebugLineInfo` to `@kernel(..., dbg_options=)`. This will add debug line information to the output assembly text:

```sh
.file	0 "/workspace/superasm" "kernel.py"
.loc	0 47 8
  vector_add_mubuf_4k:// /workspace/superasm/kernel.py:47
.file	1 "/workspace/samples/cdna3" "vector_add_mubuf_4k.py"
.loc	1 26 4
  s_load_dwordx4 s[4:7], s[0:1], 0x0
.loc	1 27 4
  s_load_dwordx4 s[8:11], s[0:1], 0x10
...
```

To debug both codegen AND kernel execution, use the `Python + ROCgdb: debug.py` VSCode launch configuration and enter the `pid` printed on the terminal to the `Enter the process PID to attach to` prompt. Wait for both *debugpy* and *ROCgdb* to attach to the python process. See [debug.py](/debug.py) for sample usage.

### No Hardware? Launch and debug in rocjitsu

`mirage` runs any launch script on an emulated GPU. `--profile mi350x` is gfx950, `mi300x` is gfx942. `--gdb` starts the script under ROCgdb in the same session.

```sh
/opt/rocm/bin/mirage run --profile mi350x -- .venv/bin/python3 -m samples.gemm_tile
/opt/rocm/bin/mirage run --profile mi350x --gdb -- .venv/bin/python3 -m samples.gemm_tile
```

```
(gdb) break gemm_tile_lds
(gdb) run
Thread 37 "gemm_tile_lds" hit Breakpoint 1, with lanes [0-63], gemm_tile_lds () at gemm_tile.py:48
(gdb) info threads        # one AMDGPU Wave per wave
(gdb) next                # next Python line of the kernel, needs DbgOptions.EmitDwarfDebugLineInfo
(gdb) x/4i $pc
(gdb) p/x $s5
(gdb) p $v2               # all 64 lanes
```

In VSCode use `rocgdb: debug.py (rocjitsu)`. The emulator is slower than hardware so launch only a few workgroups.

## Write Kernel:

To write kernels taking input arguments and returning some data, use the `@kernel_ret` from sample [samples/cdna3/hwreg.py](samples/cdna3/hwreg.py):
```py
from superasm.gen.cdna4_isa import *
from superasm.std.cdna4.lib import StdLib, lgkmcnt_hwreg
from superasm.std.gpr_allocator import SGprAllocator, VGprAllocator, sgpr_alloc, vgpr_alloc
from typing import NamedTuple, Callable, Any

class HwRegTest(NamedTuple):
    name: str
    expected: int

@kernel_ret(dbg_options=DbgOptions.EmitStackComments)
def hwreg_test(func: Function, more_tests: bool = False) -> list[HwRegTest]:
    s: SGprAllocator = sgpr_alloc()
    v: VGprAllocator = vgpr_alloc()
    I: CDNA4 = CDNA4(func)
    std: StdLib = StdLib(func)

    tests: list[HwRegTest] = list()

    offset_result: int = func.arg_ptr64("TestResults") # add metadata first
    offset_rwbuf: int = func.arg_srsrc("InOutMubuf")
    offset_rwptr: int = func.arg_ptr64("InOutMubuf_base")

    kargprt: SRegs = s.alloc(2) # alloc SGPRs
    test_result_ptr: SRegs = s.alloc(2)
    rw_mubuf: SRegs = s.alloc(4, align=4)
    rw_prt: SRegs = s.alloc(2) 
    stmp: SRegs = s.alloc(2)

    tid = v.alloc() # alloc VGPRS
    vaddr = v.alloc()
    I.v_lshlrev_b32(vaddr, 2, tid) # vaddr = tid * 4

    s_outbuffer: list[SReg] = list()

    def LGKM(sdst: SReg):
        I.s_getreg_b32(sdst, lgkmcnt_hwreg())
    def VM(sdst: SReg):        
        std.get_vmcnt(sdst=sdst, stmp32=stmp[0])

    def test(name: str, expected: int, read_reg: Callable[[SReg], Any]):
        sdst: SReg = s.alloc(1)
        read_reg(sdst) # read hardware reg LGKM or VM
        s_outbuffer.append(sdst) # store to temp regs so we dont need to issue mem store during test phase
        tests.append(HwRegTest(name, expected)) # store metadata for codegen

    I.s_load_dwordx2(test_result_ptr, kargprt, soffset=offset_result)
    I.s_load_dwordx4(rw_mubuf, kargprt, soffset=offset_rwbuf)
    I.s_load_dwordx2(rw_prt, kargprt, soffset=offset_rwptr)
    I.s_waitcnt(lgkmcnt(0))

    # BEGIN VMCNT TESTS:
    ld1 = I.buffer_load_dwordx4(vdst=v.alloc(4), vaddr=vaddr, srsrc=rw_mubuf, offen=1)
    ld2 = I.buffer_load_dwordx4(vdst=v.alloc(4), vaddr=vaddr, srsrc=rw_mubuf, offen=1, offset12=64*4*4)
    test("2x_buffer_load_dwordx4", expected=2, read_reg=VM)

    I.s_waitcnt(vmcnt(1)) # ld1 ready
    test("1x_buffer_load_dwordx4", expected=1, read_reg=VM)

    I.s_waitcnt(vmcnt(0))
    I.buffer_store_dword(ld1[0], vaddr=vaddr, srsrc=rw_mubuf, offen=1, offset12=64*4*4)
    test("1x_buffer_store_dword", expected=1, read_reg=VM)

    if more_tests:
        ... # more tests here

    #### STORE RESULTS OF TESTS:
    for i, out in enumerate(s_outbuffer):
        I.s_store_dword(sdata=out, sbase=test_result_ptr, soffset=i*4)

    I.s_waitcnt(lgkmcnt(0) & vmcnt(0))
    std.scalar_writeback() # write back L0
    I.s_endpgm()
    return tests
```

Kernel generation outputs can then be used for other purposes, such as generating supporting host code:

```py
import os

cdna3: str = os.path.join("samples", "gen_asm", "cdna3") # output folder

with open(file=os.path.join(cdna3, "hwreg.s"), mode="w+") as asmfile:
    knl, tests = hwreg_test()
    knl.serialize(output=asmfile)

    print(f"Generated {os.path.abspath(asmfile.name)}")
    with open(file=os.path.join(cdna3, "hwreg.h"), mode="w+") as incfile:
        incfile.write(f"""#pragma once
namespace generated {{
constexpr const char* test_names[] = {{{','.join(f"\"{x.name}\"" for x in tests)}}};
constexpr uint32_t expected_values[] = {{{','.join(f"{x.expected}" for x in tests)}}};
constexpr uint32_t num_tests = {len(tests)};
}}
""")
        print(f"Generated {os.path.abspath(incfile.name)}")
```

C++ result include file might look something like this:

```cpp
#pragma once
namespace generated {
    constexpr const char* test_names[] = {"2x_buffer_load_dwordx4","1x_buffer_load_dwordx4","1x_buffer_store_dword","4x_s_load_dword","1x_s_load_dwordx2","1x_s_load_dwordx4"};
    constexpr uint32_t expected_values[] = {2,1,1,3,2,2};
    constexpr uint32_t num_tests = 6;
}
```

See [samples/cdna4/fmoe/fmoe_block_scale_func.py](samples/cdna4/fmoe/fmoe_block_scale_func.py) for use of `@kernel` and [samples/cdna4/fmoe/fmoe_block_scale.py](samples/cdna4/fmoe/fmoe_block_scale.py) for use of KernelFile as a whole-file-kernel.

## Launch kernel:
```py
import array
import random

from samples.cdna3.vector_add_cpp_mubuf import vector_add_cpp_mubuf
from superasm.rtc.build_utils import launch_func
from superasm.rtc.hip_utils import hip_check, hip
from superasm.std.cdna3.mubuf import mubuf_host

NUM_ELEMENTS: int = 1024*1024
# init host buffers
host_a = array.array("f",[random.random() for i in range(0,NUM_ELEMENTS)])
host_b = array.array("f",[random.random() for i in range(0,NUM_ELEMENTS)])
host_c = array.array("f",[float(i) for i in range(0,NUM_ELEMENTS)]) # just init with something
# allocate GPU buffers
num_bytes: int = host_a.itemsize * NUM_ELEMENTS # num_records
gpu_a = hip_check(hip.hipMalloc(num_bytes))
gpu_b = hip_check(hip.hipMalloc(num_bytes))
gpu_c = hip_check(hip.hipMalloc(num_bytes))
# upload A and B to device
hip_check(hip.hipMemcpy(gpu_a,host_a,num_bytes,hip.hipMemcpyKind.hipMemcpyHostToDevice))
hip_check(hip.hipMemcpy(gpu_b,host_b,num_bytes,hip.hipMemcpyKind.hipMemcpyHostToDevice))
# create buffer resource V#
mubuf_a = mubuf_host(int(gpu_a), num_records=num_bytes)
mubuf_b = mubuf_host(int(gpu_b), num_records=num_bytes)
mubuf_c = mubuf_host(int(gpu_c), num_records=num_bytes)
# launch
threads: int = 64 # 1-wave
blocks: int = (NUM_ELEMENTS + threads - 1) // threads
launch_func(vector_add_cpp_mubuf, (blocks, 1, 1), (threads, 1, 1), mubuf_a, mubuf_b, mubuf_c)
hip_check(hip.hipDeviceSynchronize())
# cleanup
hip_check(hip.hipFree(gpu_a))
hip_check(hip.hipFree(gpu_b))
hip_check(hip.hipFree(gpu_c))
```

Or build func and run:

```py
from superasm.rtc.build_utils import build_kernel_func
module, runtime_function  = build_kernel_func(vector_add_cpp_mubuf)
runtime_function ((blocks, 1, 1), (threads, 1, 1), mubuf_a, mubuf_b, mubuf_c)
hip_check(hip.hipDeviceSynchronize())

# Optional: write hsa code object to file for use with hipModuleLoad(...)
module.write_code_object("vector_add_cpp_mubuf.co")
```

### Check FMoE sample for use of KernelFile API:
[samples/cdna4/fmoe/fmoe_block_scale_func.py](samples/cdna4/fmoe/fmoe_block_scale_func.py)

Passing arguments to the kernel assembler function and using them to generate kernel variants:
```py
from superasm.gen.cdna3_isa import *
from superasm.std.cdna3.lib import StdLib
from samples.cdna4.fmoe.fmoe_block_scale_func import CNT_WV, RoundTo, Activation

@kernel(
        workgroup_size=CNT_WV*64,
        lds_size=64*1024,
        enable_tid=VGprWorkItemID.X,
        enable_bid=SGprWorkGroupID.X | SGprWorkGroupID.Y | SGprWorkGroupID.Z,
        dbg_options=DbgOptions.Non)
def fmoe_variant(func: Function, sub_gu: int = 256, rdm: RoundTo = RoundTo.NearestAway, activation: Activation = Activation.Silu, use_vskip: bool = False, gemm2_opt: bool = True):
    std: StdLib = StdLib(func)
    SUB_GU: int = sub_gu
    RDM: RoundTo = rdm
    ACTIVATION: Activation = activation
    USE_VSKIP: bool = use_vskip
    GEMM2_OPT: bool = gemm2_opt
    ...
```

Generating and dumping multiple kernel variants:

```py
import os

from samples.cdna4.fmoe.fmoe_block_scale_func import fmoe_variant, fmoe_entrypoint, aiter_cxx_abi_func_name

fmoe_dir: str = os.path.join("samples", "gen_asm", "cdna4") # output folder

for sub_gu in [128, 192, 320]:
    kernel_variant: str = fmoe_entrypoint(sub_gu=sub_gu)
    with open(file=os.path.join(fmoe_dir, f"{kernel_variant}.s"), mode="w+", encoding="utf-8") as asmfile:
        fmoe_variant(func_name=aiter_cxx_abi_func_name(kernel_variant), sub_gu=sub_gu).serialize(output=asmfile)
        print(f"Generated {os.path.abspath(asmfile.name)}")
```

## Project Structure:
```
root
  |->generate_isa.py
  |->generate_samples.py
  |->launch.py (Launch select samples, requires rocm-bindings-hip)
  |->debug.py (Use in combination "Python + ROCgdb: debug.py" launch config)
  |->doc
  |   |->machine_readable_spec
  |       |->cdna3/README.md
  |       |->cdna4/README.md
  |->isa
  |   |->cdna3 (ISA reference listings)
  |   |   |->inst_by_encoding.txt (Instructions grouped by encodings)
  |   |   |->vop3.md (Instructions grouped by operands)
  |   |->cdna4
  |->superasm (Python package)
  |   |->kernel.py (KernelFile, @kernel)
  |   |->encoding (Instruction / Operand signatures for use in root/generate_isa.py)
  |   |   |->generic.py
  |   |   |->cdna3.py (depends on generic.py)
  |   |   |->cdna4.py (depends on cdna3.py)
  |   |->experimental (New ROCm Super Assembler API, subject to change)
  |   |   |->kernel_tracker.py (hardware resource allocation tracing for agents)
  |   |   |->kernel_builder.py
  |   |   |->kernel_cache.py
  |   |   |->kernel_executer.py
  |   |   |->pytest_utils.py
  |   |->gen (output of root/generate_isa.py)
  |   |   |->cdna3_inst.py  (cdna3.Instructions enum for all emitted mnemonics)
  |   |   |->cdna3_isa.py   (Instruction signatures for gfx940)
  |   |   |->cdna3_regs.py  (Global instructions aliases for s0..s101, v0..v255 etc)
  |   |   |->cdna4_inst.py  (cdna4.Instructions enum for all emitted mnemonics)
  |   |   |->cdna4_isa.py   (Instruction signatures for gfx950)
  |   |   |->cdna4_regs.py  (Global instructions aliases for s0..s101, v0..v255 etc)
  |   |->rtc
  |   |   |->build_utils.py (compile, build_kernel_func, launch_func)
  |   |   |->hip_utils.py (hip and hiprtc re-exports, hip_check, bench)
  |   |   |->program.py (Program, Module, Function, compile & launch kernel)
  |   |->std (standard library for kernels/instructions)
  |       |->gpr_allocator.py (sgpr_alloc, vgpr_alloc, accgpr_alloc)
  |       |->lds_allocator.py (LdsAllocator, Lds)
  |       |->cdna3
  |       |   |->lib.py (StdLib, s_add_u64, s_add_u64_u32)
  |       |   |->mubuf.py (BufSrd, mubuf_host)
  |       |->cdna4
  |       |   |->lib.py (StdLib for CDNA4 and forwards from CDNA3)
  |       |   |->mubuf.py (BufSrd, mubuf_host, forwards CDNA3 imports)
  |->tests (pytest tests)
  |->samples
      |->cdna3
      |   |-> read_lds.py, vector_add_*.py samples
      |   |-> mha (aiter PR 3757 gfx942 FP8 MHA, reverse engineered)
      |->cdna4
      |   |-> resource_tracking.py, f8f6f4_format.py
      |   |-> fmoe (fmoe_block_scale.py, launch_fmoe*.py, the aiter gfx950 64x256 fmoe generator)
      |   |-> fmha_hd256 (aiter gfx950 FP8 hd256 attention, reverse engineered)
      |->common (lifter and helpers to reverse engineer aiter code objects)
      |->launch.py
```

## Generating ISA
For ROCm Super Assembler development, generating new `/superasm/gen/*_isa.py`, `/superasm/gen/*_inst.py` and `/superasm/gen/*_regs.py`:

```sh
python generate_isa.py
```

## Generate Samples:
Generate .s LLVM assembly text for the samples into `samples/gen_asm/`.

```sh
python generate_samples.py
```

## Hazards

ROCm Super Assembler emits exactly the instructions you write. It does not insert `s_waitcnt`, `s_barrier` or `s_nop`. Both examples are from [samples/cdna4/hazard.py](samples/cdna4/hazard.py). `hazard_fixed` in that file has the fix for these and six more.

**Missing `s_waitcnt`.** The add reads the VGPR while the load is still in flight:

```python
I.global_load_dword(vgpr_raw, global_addr, OFF)
I.v_add_u32(vgpr_raw_sum, 1, vgpr_raw)
```

Run the kernel under the race plugin. `--profile mi350x` is gfx950, `mi300x` is gfx942.

```sh
/opt/rocm/bin/mirage run --profile mi350x --plugin race -- .venv/bin/python3 launch.py
```

The plugin names both instructions and the counter that was not waited for. The register numbers are whatever the allocator picked:

```
Race on VGPR v8 [workgroup (0, 0, 0), wave 0, lane 0]: read-after-write (RAW).
  Completion for wave 0 is not guaranteed; pending counters: vmcnt.
  ==>  0x7f0e2d31f638  global_load_dword v8, v[4:5]  ; <-- wave 0
  ==>  0x7f0e2d31f640  v_add_u32_e32 v9, 1, v8       ; <-- wave 0 lane 0
```

`global_load_dword` counts only on `vmcnt`, so wait before the add:

```python
I.global_load_dword(vgpr_raw, global_addr, OFF)
I.s_waitcnt(vmcnt(0))
I.v_add_u32(vgpr_raw_sum, 1, vgpr_raw)
```

If the report says `no synchronization between waves`, the wait is not enough. Wait for the LDS write, then add `I.s_barrier()`.

**Missing `s_nop`.** A VALU instruction writes a VGPR and the next MFMA reads it. That pair needs 2 wait states ([CDNA3 7.5](doc/machine_readable_spec/cdna3/README.md#75-dependency-resolution-required-independent-instructions) Table 37, [CDNA4 7.6](doc/machine_readable_spec/cdna4/README.md#76-dependency-resolution-required-independent-instructions) Table 38):

```python
I.v_mov_b32(mfma_a[0], thread_id_x)
I.v_mfma_f32_16x16x16_bf16(acc_mfma, mfma_a, mfma_b, acc_mfma)
```

The race plugin prints nothing for this pair. No tool reports it, so check sequences like this against [4.5, Table 11](doc/machine_readable_spec/cdna3/README.md#45-manually-inserted-wait-states-nops) ([CDNA4](doc/machine_readable_spec/cdna4/README.md#45-manually-inserted-wait-states-nops)) and the MFMA table above. `s_nop N` inserts N + 1 wait states, so 2 wait states is `s_nop 1`:

```python
I.v_mov_b32(mfma_a[0], thread_id_x)
I.s_nop(1)
I.v_mfma_f32_16x16x16_bf16(acc_mfma, mfma_a, mfma_b, acc_mfma)
```

Independent instructions between the two also count. For an MFMA the spec only counts VALU instructions, so move independent VALU work in between before you add an `s_nop`.

See [AGENTS.md](AGENTS.md) section 19 for the other counters and the full tables.

## ENV VARS:
* `SUPERASM_ENFORCE_GPR_TUPLE_ALIGNMENT` boolean: assert all GPR pairs to be 64 bit aligned
* `SUPERASM_VALIDATE_KERNEL_ARGUMENTS` boolean: assert that parameters passed to `superasm.rtc.program.Function` roughly match the kernel metadata.
* `SUPERASM_VALIDATE_LDS_ALLOCATED` boolean: assert that a kernel may not use `ds_, _lds_, lds=1` instructions / modifiers when `amdhsa_group_segment_fixed_size` is 0.
* `SUPERASM_ALLOCATION_TRACKER_VALIDATE_ACCESS` KernelTracker events valiate addr[0] and addr[-1] against current allocations to detect static OoB.

## Generated Encoding Documents:
* [CDNA3](isa/cdna3):
    * [DS](isa/cdna3/ds.md)
    * [FLAT](isa/cdna3/flat.md)
    * [MTBUF](isa/cdna3/mtbuf.md)
    * [MUBUF](isa/cdna3/mubuf.md)
    * [SMEM](isa/cdna3/smem.md)
    * [SOP1](isa/cdna3/sop1.md)
    * [SOP2](isa/cdna3/sop2.md)
    * [SOPC](isa/cdna3/sopc.md)
    * [SOPK](isa/cdna3/sopk.md)
    * [SOPP](isa/cdna3/sopp.md)
    * [VOP1](isa/cdna3/vop1.md)
    * [VOP2](isa/cdna3/vop2.md)
    * [VOP3](isa/cdna3/vop3.md)
    * [VOP3P](isa/cdna3/vop3p.md)
    * [VOPC](isa/cdna3/vopc.md)
* [CDNA4](isa/cdna4) Diff to CDNA3:
    * [DS](isa/cdna4/ds.md)
    * [MUBUF](isa/cdna4/mubuf.md)
    * [VOP1](isa/cdna4/vop1.md)
    * [VOP2](isa/cdna4/vop2.md)
    * [VOP3](isa/cdna4/vop3.md) ([diff](isa/cdna4/vop3_diff.md))
    * [VOP3P](isa/cdna4/vop3p.md)

## Contributing
For bugs and feature requests, open a [GitHub Issue](../../issues).

## License
This project is licensed under the [MIT](LICENSE).