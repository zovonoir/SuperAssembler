<!-- Copyright Advanced Micro Devices, Inc. -->
<!-- SPDX-License-Identifier: MIT -->

# aiter PR 3757: gfx942 FP8 causal batch-prefill MHA, reverse engineered

[aiter PR 3757](https://github.com/ROCm/aiter/pull/3757) (not merged) adds assembly kernels for FP8 hd128 causal
batch prefill on MI308 (gfx942). Q is packed by `cu_seqlens_q`, K and V are in a paged cache (`kv_indptr`,
`kv_page_indices`), K has a per-token descale, V a per-head descale. The PR ships four code objects in
`hsa/gfx942/fmha_v3_fwd/MI308/` and no generator source.

`fmha_fwd_fp8_qkptph.py` is a generator for the `ps` code object (page size 16, 256 query rows per work-group), recovered
from the binary. It regenerates the code object of the PR head byte for byte (`.text` and kernel descriptor).
`ps64`, `qt128` and `qt64_4w_16x16_kv64_1buf` are not covered.

| File | Content |
|---|---|
| `fmha_fwd_fp8_qkptph.py` | the generator: `MhaConfig`, `generate()`, kernel structure in the module docstring |
| `aiter_abi.py` | the 768 byte argument buffer (`qkptph_kernargs` of `csrc/py_itfs_cu/asm_mha_batch_prefill.cu`), descriptor fields |
| `verify.py` | builds the kernel, compares it with the code object in an aiter checkout |
| `../../common/` | lifter, instruction-stream comparison, assemble / compare helpers (gfx942 and gfx950) |

## Verify

```sh
git -C /path/to/aiter fetch origin pull/3757/head:refs/prsrc/3757
python -m samples.cdna3.mha.verify --aiter /path/to/aiter
pytest tests/test_mha_gfx942_qkptph.py      # no aiter checkout needed, hashes of the shipped code object
```

No GPU is needed, only the ROCm clang. MI308 is gfx942; the generated kernel was not run on a GPU.

## How it was recovered

1. Lift: `python -m samples.common.lift_disasm kernel.dis gfx942` turns the `llvm-objdump` disassembly into PyISA
   statements. Rebuilt with `samples.common.re_tools.lifted_kernel_builder`, all 22 code object revisions of the PR
   reassemble byte-identical, so PyISA can express everything the kernels use.
2. Structure: the control flow and diffs between the loop copies show the design. Waves 0-3 and 4-7 run separate code
   (K loader and V loader) synchronized by `s_barrier`; each runs an unmasked and a causal-masked loop, each loop in a
   ping and a pong copy that differ only in LDS buffer offsets, DPP lane selects, page register sets and `vmcnt` values.
3. Generator: written section by section, comparing the instruction stream with the reference after every step
   (`samples.common.re_tools.normalized` / `first_difference`, branch targets compared by position). Loads are
   "packets" placed after given MFMAs of the S and P @ V loops.
4. Byte check: `verify.py`.

Things worth knowing about the kernel:

* softmax of unmasked tiles uses a Schraudolph-style exp2: `cvt_u32(S * c * 2^23 + bias)` reinterpreted as float;
  masked tiles use `v_exp_f32`.
* the K descale is per token, looked up through the page index of the key; P is quantized to fp8 with `v_cvt_pk_fp8_f32`
  and scaled by `p_scale` (`log2(p_scale)` is added to the exponent).
* the persistent schedule walks the query tiles from the last (most keys) in snake order over `s_sched_groups`.
