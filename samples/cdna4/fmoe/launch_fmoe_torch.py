# Copyright Advanced Micro Devices, Inc.
# SPDX-License-Identifier: MIT

from enum import Enum
from typing import Optional, Tuple

from superasm.kernel import KernelFile
from superasm.rtc.program import Module, Function
from superasm.rtc.hip_utils import get_CUs
from superasm.rtc.build_utils import build_kernel_file

from .launch_fmoe import launch_fmoe
from .fmoe_block_scale_func import generate_aiter_fmoe_variants_multi_file, Activation

type FMoELut = dict[Tuple[int, Activation, bool], Function]
def build_fmoe(arch: str | None = None) -> FMoELut:
    knlfiles: dict[Tuple[int, Activation, bool], KernelFile] = generate_aiter_fmoe_variants_multi_file()
    modules: FMoELut = dict()

    for k, v in knlfiles.items():
        module: Module = build_kernel_file(file=v, kernel_name=f"fmoe({k})", arch=arch, load_functions=True)
        modules[k] =  next(iter(module.functions.values()))

    return modules

FMOE_32XLUT: FMoELut = build_fmoe()

# get_heuristic_kernel(inter_dim, sorted_expert_ids.size(0), config_map, 0, kernel_name);
def get_heuristic_kernel(lut: FMoELut, inter_dim: int, sub_X_cnt: int, num_cu: int, activation: Activation = Activation.Silu, use_vskip: bool = False) -> Tuple[Function | None, int]:
    empty_cu: int = num_cu
    round: int = 0xffffffff
    selected_knl: Function | None = None
    selected_subgu: int = 0
    for (sub_gu, act, vskip), func in lut.items():
        if inter_dim % sub_gu == 0 and activation == act and use_vskip == vskip:
            tg_num: int = inter_dim // sub_gu * sub_X_cnt # how many thread_groups are needed to handel inter_dim
            local_round: int = (tg_num+num_cu-1) // num_cu # align_up(tg_num, num_cu)
            if (local_round < round or (local_round == round and empty_cu > local_round*num_cu-tg_num)):
                round = local_round
                empty_cu = local_round * num_cu - tg_num
                selected_knl = func
                selected_subgu = sub_gu

    return selected_knl, selected_subgu

from torch import Tensor, bfloat16 # type: ignore[reportMissingImports]

def fmoe_fp8_blockscale_g1u1(
    out: Tensor, # ptr_O        [token_cnt, dim]
    input: Tensor, # ptr_X      [token_cnt, dim] M,K
    gate: Tensor, # ptr_GU      [expert, inter_dim*2, dim] N,K (w1)
    down: Tensor, # ptr_D       [expert, dim, inter_dim] (w2)
    sorted_token_ids: Tensor, # ptr_STP [max_num_tokens_padded]
    sorted_weights: Tensor, # ptr_SW [max_num_tokens_padded]
    sorted_expert_ids: Tensor, # ptr_SEP [max_num_m_blocks]
    num_valid_ids: Tensor, # [1]
    input_scale: Tensor, #  [expert, 1, dim]
    fc1_scale: Tensor, #    [expert, 1, inter_dim]
    fc2_scale: Tensor, #    [expert, 1, dim]
    fc_scale_blkn: int = 128,
    fc_scale_blkk: int = 128,
    activation: Optional[Enum] = None #ActivationType.Silu.value,
) -> None:
    w1 = gate
    w2 = down
    inter_dim_: int= down.size(2)
    token_cnt: int = out.size(0)
    dim: int       = w2.size(1)
    sub_X_cnt: int = sorted_expert_ids.size(0)
    eprt: int      = w1.size(0)
    inter_dim: int = w2.size(2) * (w2.size(1) // w1.size(2))

    input_dqn = input_scale
    w1_dqn = fc1_scale
    w2_dqn = fc2_scale

    # TODO: const char* vs_env_value = std::getenv("AITER_ENABLE_VSKIP");
    if out.dtype == bfloat16 and inter_dim_ % 128 == 0 and fc_scale_blkn == 128 and fc_scale_blkk == 128:
        I_elemSize: int = 1 # FP8
        O_elemSize: int = 2 # bfloat16

        stride_X: int   = input.stride(0) * input.element_size()
        stride_GU: int  = dim * I_elemSize
        stride_D: int   = inter_dim * I_elemSize
        stride_O: int   = dim * O_elemSize
        stride_expert_GU:int    = stride_GU * inter_dim
        stride_expert_D:int     = stride_D * dim
        stride_expert_GUDQN:int = w1_dqn.stride(0) * w1_dqn.element_size()
        stride_expert_DDQN:int  = w2_dqn.stride(0) * w2_dqn.element_size()
        #stride_expert_SMTDQN:int = inter_dim * 4 #sizeof(float)

        if inter_dim * 2 == w1.size(1):
            stride_expert_GU *= 2

        func: Function | None
        func, sub_gu = get_heuristic_kernel(FMOE_32XLUT, inter_dim=inter_dim, sub_X_cnt=sub_X_cnt, num_cu=get_CUs())
        if func == None:
            raise ValueError(f"Failed to find fmoe kernel variant for inter_dim {inter_dim}, sub_X_cnt {sub_X_cnt}")

        blocks_x: int = ((inter_dim + sub_gu - 1) // sub_gu) # TODO: cross check with fmoe.cpp launch config!
        launch_fmoe(
            func,
            blocks_x=blocks_x,
            blocks_y=sub_X_cnt,
            ptr_O=out.data_ptr(),
            ptr_X=input.data_ptr(),
            ptr_GU=gate.data_ptr(),
            ptr_Xc=num_valid_ids.data_ptr(),
            ptr_D=down.data_ptr(),
            ptr_XQ=input_dqn.data_ptr(),
            ptr_GQ=w1_dqn.data_ptr(),
            ptr_DQ=w2_dqn.data_ptr(),
            ptr_STP=sorted_token_ids.data_ptr(),
            ptr_SW=sorted_weights.data_ptr(),
            ptr_SEP=sorted_expert_ids.data_ptr(),
            dim=dim,
            inter_dim=inter_dim,
            token_cnt=token_cnt,
            expert_cnt=eprt,
            stride_X=stride_X,
            stride_GU=stride_GU,
            stride_D=stride_D,
            stride_O=stride_O,
            stride_expert_GU=stride_expert_GU,
            stride_expert_D=stride_expert_D,
            stride_expert_GU_quant=stride_expert_GUDQN,
            stride_expert_D_quant=stride_expert_DDQN
        )
