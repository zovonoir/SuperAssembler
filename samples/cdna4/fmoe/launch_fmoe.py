# Copyright Advanced Micro Devices, Inc.
# SPDX-License-Identifier: MIT

from superasm.rtc.program import Function
from superasm.rtc.hip_utils import DeviceArray
from superasm.std.cdna3.mubuf import BufSrd, mubuf_host
from ctypes import c_uint32

def launch_fmoe(
        kernel: Function,
        # threads: int = 256, This is fixed for 4 Wave kernel
        blocks_x: int, #  ((inter_dim + sub_GU - 1) / sub_GU)
        blocks_y: int, # sub_X_cnt
        ptr_O: DeviceArray | int, # ptr_R
        ptr_X: DeviceArray | int,
        ptr_GU: DeviceArray | int,
        ptr_Xc: DeviceArray | int,
        ptr_D: DeviceArray | int,
        ptr_XQ: DeviceArray | int,
        ptr_GQ: DeviceArray | int,
        ptr_DQ: DeviceArray | int,
        #ptr_SMQ: DeviceArray, # GsmQ, smooth quant not supported, but we need to pass ptr
        ptr_STP: DeviceArray | int, # sorted token prts/ids
        ptr_SW: DeviceArray | int, # expert weights
        ptr_SEP: DeviceArray | int, # sorted expert ids
        dim: int, # dim_len
        inter_dim: int, # hidden_dim
        token_cnt: int,
        expert_cnt: int, # eprt_cnt
        stride_X: int, # Xs
        stride_GU: int,# GUs
        stride_D: int, # Ds
        stride_O: int, # Rs
        stride_expert_GU: int, # eGUs
        stride_expert_D: int, # eDs
        stride_expert_GU_quant: int, # eGUQs
        stride_expert_D_quant: int, # eDQs
        #stride_expert_SMQ: int # s_eGsmQs not used by this kernel variant
        ):

    # https://github.com/ROCm/hip-python/blob/eff2b84d33bf455f5fc8224f162e6745709b11d6/hip-python/hip/_util/types.pyx#L1439

    threads: int = 256
    def mubuf_from(da: DeviceArray | int, num_records: int = 0, stride: int = 0) -> BufSrd:
        if isinstance(da, int):
            return mubuf_host(da, num_records=num_records, stride=stride)
        return mubuf_host(int(da), num_records=num_records, stride=stride)

    args = [
        mubuf_from(ptr_O),
        mubuf_from(ptr_X),
        mubuf_from(ptr_GU),
        mubuf_from(ptr_Xc),
        mubuf_from(ptr_D),
        mubuf_from(ptr_XQ),
        mubuf_from(ptr_GQ),
        mubuf_from(ptr_DQ),
        mubuf_host(0, 0), # ptr_SMQ
        mubuf_from(ptr_STP),
        mubuf_from(ptr_SW),
        mubuf_from(ptr_SEP),
        c_uint32(dim), c_uint32(0), c_uint32(0), c_uint32(0),
        c_uint32(inter_dim), c_uint32(0), c_uint32(0), c_uint32(0),
        c_uint32(token_cnt), c_uint32(0), c_uint32(0), c_uint32(0),
        c_uint32(expert_cnt), c_uint32(0), c_uint32(0), c_uint32(0),
        c_uint32(stride_X), c_uint32(0), c_uint32(0), c_uint32(0),
        c_uint32(stride_GU), c_uint32(0), c_uint32(0), c_uint32(0),
        c_uint32(stride_D), c_uint32(0), c_uint32(0), c_uint32(0),
        c_uint32(stride_O), c_uint32(0), c_uint32(0), c_uint32(0),
        c_uint32(stride_expert_GU), c_uint32(0), c_uint32(0), c_uint32(0),
        c_uint32(stride_expert_D), c_uint32(0), c_uint32(0), c_uint32(0),
        c_uint32(stride_expert_GU_quant),c_uint32(0), c_uint32(0), c_uint32(0),
        c_uint32(stride_expert_D_quant), c_uint32(0), c_uint32(0), c_uint32(0),
        c_uint32(0),  c_uint32(0), c_uint32(0), c_uint32(0) # s_eGsmQs
    ]

    kernel.call(args=args, grid=(blocks_x, blocks_y, 1), block=(threads, 1, 1))
