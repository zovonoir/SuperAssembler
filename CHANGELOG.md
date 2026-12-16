<!-- Copyright Advanced Micro Devices, Inc. -->
<!-- SPDX-License-Identifier: MIT -->

# Change Log

<!--
Template for future releases. Copy it above the latest release and remove the empty sections.

## [x.y.z]

### Added

### Changed

### Removed

### Optimized

### Resolved issues

### Known issues

### Upcoming changes
-->

## [Unreleased]

### Added

- Complete Simplified Chinese editions of the CDNA3 and CDNA4 architecture whitepapers and ISA reference guides under `doc/machine_readable_spec/`, preserving instruction names, code, numeric data, figures, and reference anchors.
- A Chinese architecture reading guide in `doc/README.zh-CN.md` and bilingual navigation between the original documents and their translations.

## [0.0.5]

Initial public release of ROCm Super Assembler.

### Added

- `superasm`, an AMDGPU ISA macro assembly language embedded in Python for CDNA3 (gfx940, gfx942) and CDNA4 (gfx950). It emits assembly for the LLVM AMDGPU backend.
- Generated, typed instruction signatures with encoding-specific operand validation, generated from the machine readable ISA specification.
- SGPR, VGPR, AGPR, TTMP and LDS allocators.
- HSA kernel metadata, code object descriptor and DWARF debug information generation for debugging with ROCgdb.
- Runtime compilation and launch with `rocm-bindings-hip` in `superasm.rtc`.
- Standard library helpers for CDNA3 and CDNA4 in `superasm.std`.
- Experimental register, LDS, buffer and memory access tracing with `KernelTracker` in `superasm.experimental`.

### Known issues

- APIs are still evolving, kernels might have to be adapted. `superasm.experimental` is subject to change.
- `superasm` does not insert `s_waitcnt`, `s_barrier` or `s_nop`. The kernel author resolves memory and wait state hazards.
- Nested source modifiers are not supported. `neg(abs(v[0]))` and `abs(neg(v[0]))` keep only the outermost modifier and drop the inner one without an error.
- There is no API for RDNA architectures.
- Building kernels under `python -O` removes the assertions that validate the emitted assembly.
