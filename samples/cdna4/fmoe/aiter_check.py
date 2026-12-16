# Copyright Advanced Micro Devices, Inc.
# SPDX-License-Identifier: MIT

"""Run the 64x256 kernel through aiter (fmoe_fp8_blockscale_g1u1) and compare with the torch reference of
aiter/op_tests/test_moe_blockscale.py. Needs aiter and a gfx950 GPU.

aiter loads the code object from its own hsa/gfx950/fmoe/<act>/ directory. To test a generated code object, copy it over
the shipped one first (keep a backup), see README.md.

    python -m samples.cdna4.fmoe.aiter_check --aiter /sgl-workspace/aiter --activation silu -m 1 64 1000 4096
"""

import argparse
import os

import torch

from .fmoe_fp8_4wv import Activation, FmoeConfig


def load_reference(aiter_dir: str) -> dict:
    """the definitions of op_tests/test_moe_blockscale.py, without its command line part"""
    path: str = os.path.join(aiter_dir, "op_tests", "test_moe_blockscale.py")
    with open(path) as f:
        src: str = f.read().split("\nparser = argparse.ArgumentParser")[0]
    ns: dict = {"__name__": "test_moe_blockscale", "__file__": path}
    exec(compile(src, path, "exec"), ns)
    return ns


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--aiter", required=True, help="aiter source directory (for op_tests/test_moe_blockscale.py)")
    parser.add_argument("--activation", choices=["silu", "gelu"], default="silu")
    parser.add_argument("-m", type=int, nargs="*", default=[1, 64, 1000, 4096], help="tokens")
    parser.add_argument("-dim", type=int, default=7168)
    parser.add_argument("-idim", type=int, default=256)
    parser.add_argument("-e", type=int, default=256, help="experts")
    parser.add_argument("-k", type=int, default=8, help="topk")
    parser.add_argument("--save", help="save the kernel outputs to this file (torch.save), to compare two code objects")
    args = parser.parse_args()

    import aiter
    import torch.nn.functional as F
    from aiter import ActivationType

    ns: dict = load_reference(args.aiter)
    act: int = getattr(ActivationType, args.activation.capitalize()).value
    kernel: str = FmoeConfig(Activation.Silu if args.activation == "silu" else Activation.Gelu).entrypoint()  # aiter looks kernels up by symbol
    outputs: dict = {}

    def asm_moe_64x256(hidden_states: torch.Tensor, w1: torch.Tensor, w2: torch.Tensor, topk_weights: torch.Tensor, topk_ids: torch.Tensor, fc1_scale: torch.Tensor, fc2_scale: torch.Tensor, a1_scale: torch.Tensor, scale_blk: tuple[int, int] = (128, 128)) -> torch.Tensor:
        """asm_moe_test of the test, with the row tile (block_size_M) of the 64x256 kernel and the kernel named"""
        model_dim: int = hidden_states.shape[-1]
        topk: int = topk_ids.shape[-1]
        sorted_token_ids, sorted_weights, sorted_expert_ids, num_valid_ids, out_asm = ns["moe_sorting"](topk_ids, topk_weights, w1.shape[0], model_dim, torch.bfloat16, block_size=64)
        aiter.fmoe_fp8_blockscale_g1u1(out_asm, hidden_states, w1, w2, sorted_token_ids, sorted_weights, sorted_expert_ids, num_valid_ids, topk, a1_scale, fc1_scale, fc2_scale, kernel, scale_blk[0], scale_blk[1], None, act, 64)
        outputs[hidden_states.shape[0]] = out_asm.clone()
        return out_asm

    ns["asm_moe_test"] = asm_moe_64x256
    if args.activation == "gelu":  # the reference computes act(gate) * up with F.silu; the kernel uses the tanh form of GELU
        class _F:
            def __getattr__(self, name):
                return getattr(F, name)

            @staticmethod
            def silu(x):
                return F.gelu(x, approximate="tanh")

        ns["F"] = _F()
    for m in args.m:
        torch.manual_seed(0)
        ns["m"] = m  # test_fmoe prints the global m of its command line loop
        ns["test_fmoe"](torch.bfloat16, m, args.dim, args.idim, (128, 128), args.e, args.k, quant="No", use_g1u1=True)
    if args.save:
        torch.save(outputs, args.save)


if __name__ == "__main__":
    main()
