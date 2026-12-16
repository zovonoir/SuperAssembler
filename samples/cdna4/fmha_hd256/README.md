<!-- Copyright Advanced Micro Devices, Inc. -->
<!-- SPDX-License-Identifier: MIT -->

# aiter PRs 3732 / 4733 / 4971: gfx950 FP8 hd256 forward attention, reverse engineered

The aiter PRs ship assembly kernels without generator source code. They are fmha_v3 forward kernels for head dim 256 with
FP8 Q, K and V on MI350 (gfx950). All the code objects are in `hsa/gfx950/fmha_v3_fwd/`:

| PR | Code objects |
|---|---|
| [3732](https://github.com/ROCm/aiter/pull/3732) | first `fwd_hd256_fp8.co` |
| [4733](https://github.com/ROCm/aiter/pull/4733) | perf rewrite of `fwd_hd256_fp8.co`, `fwd_hd256_fp8_causal.co` |
| [4971](https://github.com/ROCm/aiter/pull/4971) | `fwd_hd256_fp8_paged_varlen.co`, `fwd_hd256_fp8_causal_paged_varlen.co` (LINEAR paged KV, varlen Q) |

`fmha_fwd_hd256_fp8.py` is a generator recovered from the binaries. It regenerates two code objects byte for byte
(`.text` and kernel descriptor):

| `FmhaConfig` | Code object | aiter |
|---|---|---|
| `FmhaConfig()` | `fwd_hd256_fp8.co` | PR 4733 (5c0fece96), unchanged up to main |
| `FmhaConfig(paged_varlen=True)` | `fwd_hd256_fp8_paged_varlen.co` | PR 4971 (bfac1117d) |

Not covered:
- The versions of `fwd_hd256_fp8.co` from PR 3732 and PR 4657. About 2900 of 4100 instructions differ from the PR 4733
  version.
- The causal variants.

| File | Content |
|---|---|
| `fmha_fwd_hd256_fp8.py` | the generator: `FmhaConfig`, `generate()`, the kernel structure is in the module docstring |
| `aiter_abi.py` | the argument buffer: 656 bytes, or 688 with `cu_seqlens_q` and `seqlens_kvcache`. The layout is the one of `samples/cdna3/mha/aiter_abi.py` without its batch-prefill tail. Also the descriptor fields |
| `verify.py` | builds both kernels and compares them with the code objects in an aiter checkout |
| `../../common/` | lifter, instruction-stream comparison, assemble / compare helpers |

## Verify

```sh
python -m samples.cdna4.fmha_hd256.verify --aiter /path/to/aiter
pytest tests/test_fmha_hd256_gfx950.py      # no aiter checkout needed, hashes of the shipped code objects
```

Only the ROCm clang is needed, no GPU. The generated kernels were not run on a GPU. They are the same bytes as the
shipped ones.

## How it was recovered

The method is the one of `samples/cdna3/mha`:

1. Lift. All 6 hd256 code object revisions of the three PRs reassemble byte-identical through
   `samples.common.lift_disasm`. The lifter learned `ds_swizzle` `offset:swizzle(...)` for these kernels.
2. Structure:
   - Waves 0-3 load K and waves 4-7 load V.
   - Each path has a full-tile loop and a masked loop, each in a ping and a pong copy.
   - The loads of the next tile are packets after given MFMAs.
3. Generator. It was written section by section against the instruction stream of the PR 4733 kernel.
4. paged_varlen. Its diff to the PR 4733 kernel is about 270 lines, so it is a flag:
   - Extra arguments.
   - A batch lookup, and an early exit for tiles past the query rows.
   - A per-page K / V base: `v_readfirstlane` of the page index, then `s_mul_hi` / `s_mul`.
   - Page-index loads instead of the row increments.
   - An `s_waitcnt vmcnt(0)` per loop body.
