# Copyright Advanced Micro Devices, Inc.
# SPDX-License-Identifier: MIT

from io import TextIOBase

from samples.cdna3.vector_add_cpp_mubuf import vector_add_cpp_mubuf
from samples.cdna3.vector_add_global_load import vector_add_global_load
from samples.cdna3.vector_add_mubuf_4k import vector_add_mubuf_4k
from samples.cdna3.hwreg import hwreg_test
from samples.cdna4.fmoe.fmoe_block_scale_func import fmoe_variant, fmoe_entrypoint, aiter_cxx_abi_func_name
from samples.cdna3.gemm_fp8_8w import gemm_fp8_8w
from samples.cdna3.write_lds import write_b32_lds, write_dword_index_xor_valu_lds
from samples.cdna3.read_lds import read_lds
from samples.cdna3.gemm_tile import gemm_tile_lds, gemm_tile_prefetch
from samples.cdna4.f8f6f4_format import f8f6f4_format_test
from samples.cdna4.hazard import hazard, hazard_fixed
from samples.cdna4.gemm_fp8_4w import gemm_fp8_4w
from samples.cdna4.gemm_tile import gemm_tile_mfma_cdna4
from samples.rdna3_5.gemm_tile import gemm_tile_wmma_gfx11
from superasm.debuginfo import DbgOptions
from superasm.experimental.kernel_tracker import LDSConfig
from superasm.kernel import KernelFile

import os 

def add_license(output: TextIOBase):
    output.write(
"""
// Copyright Advanced Micro Devices, Inc.
// SPDX-License-Identifier: MIT
// THIS FILE IS GENERATED. DO NOT MODIFY MANUALLY!

""")

if __name__ == '__main__':
    src_path:str = os.path.dirname(os.path.realpath(__file__))
    gen_asm: str = os.path.join(src_path, "samples", "gen_asm")
    cdna3: str = os.path.join(gen_asm, "cdna3")
    cdna4: str = os.path.join(gen_asm, "cdna4")
    rdna3_5: str = os.path.join(gen_asm, "rdna3_5")

    with open(file=os.path.join(cdna3, "hwreg.s"), mode="w+") as asmfile:
        add_license(asmfile)
        knl, tests = hwreg_test()
        knl.serialize(output=asmfile)

        print(f"Generated {os.path.abspath(asmfile.name)}")
        with open(file=os.path.join(cdna3, "hwreg.h"), mode="w+") as incfile:
            add_license(incfile)
            incfile.write(f"""#pragma once
namespace generated {{
    constexpr const char* test_names[] = {{{','.join(f"\"{x.name}\"" for x in tests)}}};
    constexpr uint32_t expected_values[] = {{{','.join(f"{x.expected}" for x in tests)}}};
    constexpr uint32_t num_tests = {len(tests)};
}}
""")
            print(f"Generated {os.path.abspath(incfile.name)}")

    with open(file=os.path.join(cdna4, "matrix_format.s"), mode="w+") as asmfile:
        add_license(asmfile)
        f8f6f4_format_test().serialize(output=asmfile)
        print(f"Generated {os.path.abspath(asmfile.name)}")

    with open(file=os.path.join(cdna4, f"{fmoe_entrypoint(sub_gu=256)}.s"), mode="w+", encoding="utf-8") as asmfile:
        add_license(asmfile)
        from samples.cdna4.fmoe.fmoe_block_scale import serialize_fmoe # this will call generation code
        asmfile.write(serialize_fmoe())
        print(f"Generated {os.path.abspath(asmfile.name)}")

    for sub_gu in [128, 192, 320]: # skip 256 generated above
        kernel_variant: str = fmoe_entrypoint(sub_gu=sub_gu)
        with open(file=os.path.join(cdna4, f"{kernel_variant}.s"), mode="w+", encoding="utf-8") as asmfile:
            add_license(asmfile)
            fmoe_variant(func_name=aiter_cxx_abi_func_name(kernel_variant), sub_gu=sub_gu).serialize(output=asmfile)
            print(f"Generated {os.path.abspath(asmfile.name)}")

    with open(file=os.path.join(cdna3, "vector_add_global_load.s"), mode="w+") as asmfile:
        add_license(asmfile)
        vector_add_global_load().serialize(output=asmfile)
        print(f"Generated {os.path.abspath(asmfile.name)}")
    
    with open(file=os.path.join(cdna3, "vector_add_cpp_mubuf.s"), mode="w+") as asmfile:
        add_license(asmfile)
        vector_add_cpp_mubuf().serialize(output=asmfile)
        print(f"Generated {os.path.abspath(asmfile.name)}")

    with open(file=os.path.join(cdna3, "vector_add_mubuf_4k.s"), mode="w+") as asmfile:
        add_license(asmfile)
        vector_add_mubuf_4k().serialize(output=asmfile)
        print(f"Generated {os.path.abspath(asmfile.name)}")

    with open(file=os.path.join(cdna3, "gemm_fp8_8w.s"), mode="w+") as asmfile:
        add_license(asmfile)
        gemm_fp8_8w().serialize(output=asmfile)
        print(f"Generated {os.path.abspath(asmfile.name)}")

    with open(file=os.path.join(cdna3, "write_b32_lds_64k.s"), mode="w+") as asmfile:
        add_license(asmfile)
        knl = write_b32_lds(lds_size=64*1024)
        knl.serialize(output=asmfile)
        print(f"Generated {os.path.abspath(asmfile.name)}")

    with open(file=os.path.join(cdna3, "write_dword_index_xor_valu_lds_64k.s"), mode="w+") as asmfile:
        add_license(asmfile)
        knl = write_dword_index_xor_valu_lds(lds_size=64*1024)
        knl.serialize(output=asmfile)
        print(f"Generated {os.path.abspath(asmfile.name)}")

    with open(file=os.path.join(cdna3, "read_lds_64k.s"), mode="w+") as asmfile:
        add_license(asmfile)
        knl = read_lds(lds_size=64*1024)
        knl.serialize(output=asmfile)
        print(f"Generated {os.path.abspath(asmfile.name)}")

    with open(file=os.path.join(cdna4, "hazard.s"), mode="w+") as asmfile:
        add_license(asmfile)
        hazard().serialize(output=asmfile)
        print(f"Generated {os.path.abspath(asmfile.name)}")

    with open(file=os.path.join(cdna4, "hazard_fixed.s"), mode="w+") as asmfile:
        add_license(asmfile)
        hazard_fixed().serialize(output=asmfile)
        print(f"Generated {os.path.abspath(asmfile.name)}")

    with open(file=os.path.join(cdna4, "write_b32_lds_160k.s"), mode="w+") as asmfile:
        add_license(asmfile)
        knl = write_b32_lds(lds_size=160*1024)
        knl.serialize(output=asmfile)
        print(f"Generated {os.path.abspath(asmfile.name)}")

    with open(file=os.path.join(cdna4, "write_dword_index_xor_valu_lds_160k.s"), mode="w+") as asmfile:
        add_license(asmfile)
        knl = write_dword_index_xor_valu_lds(lds_size=160*1024)
        knl.serialize(output=asmfile)
        print(f"Generated {os.path.abspath(asmfile.name)}")

    with open(file=os.path.join(cdna4, "read_lds_160k.s"), mode="w+") as asmfile:
        add_license(asmfile)
        knl = read_lds(lds_size=160*1024)
        knl.serialize(output=asmfile)
        print(f"Generated {os.path.abspath(asmfile.name)}")

    # the GEMM kernels for n = 4096 and k = 1024, each with its fastest configuration
    gemm_n: int = 4096
    gemm_k: int = 1024
    gemm_tiles: list[tuple[str, KernelFile]] = [
        (cdna3, gemm_tile_lds(KernelFile(DbgOptions.Non), None, gemm_n, gemm_k, workgroup_size=256, tile_m=4, row_padding=256, lds_config=LDSConfig.cdna3(), trace_path=None)),
        (cdna3, gemm_tile_prefetch(KernelFile(DbgOptions.Non), None, gemm_n, gemm_k, workgroup_size=256, tile_m=32, tile_n=4, k_chunk=256, A_bufs=1, B_bufs=4, lds_config=LDSConfig.cdna3(), trace_path=None)),
        (cdna4, gemm_tile_mfma_cdna4(KernelFile(DbgOptions.Non), None, gemm_n, gemm_k, tile_m=128, tile_n=128, waves_m=2, waves_n=2, k_chunk=128, A_blocks=8, grid_x=16, lds_config=LDSConfig.cdna4(), trace_path=None)),
        (cdna4, gemm_fp8_4w(KernelFile(DbgOptions.Non), None, m=4096, n=gemm_n, k=gemm_k)),
        (rdna3_5, gemm_tile_wmma_gfx11(KernelFile(DbgOptions.Non), None, gemm_n, gemm_k, tile_m=64, tile_n=64, waves_m=4, waves_n=2, k_chunk=64, grid_x=32, lds_config=LDSConfig.cdna3(), trace_path=None)),
    ]
    for directory, knl in gemm_tiles:
        with open(file=os.path.join(directory, f"{knl.first_symbol()}.s"), mode="w+") as asmfile:
            add_license(asmfile)
            knl.serialize(output=asmfile)
            print(f"Generated {os.path.abspath(asmfile.name)}")
