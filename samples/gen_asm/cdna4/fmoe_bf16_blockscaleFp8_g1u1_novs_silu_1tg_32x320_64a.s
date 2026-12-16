
// Copyright Advanced Micro Devices, Inc.
// SPDX-License-Identifier: MIT
// THIS FILE IS GENERATED. DO NOT MODIFY MANUALLY!

.text
.globl _ZN5aiter53fmoe_bf16_blockscaleFp8_g1u1_novs_silu_1tg_32x320_64aE
.p2align 8
.type _ZN5aiter53fmoe_bf16_blockscaleFp8_g1u1_novs_silu_1tg_32x320_64aE,@function
  _ZN5aiter53fmoe_bf16_blockscaleFp8_g1u1_novs_silu_1tg_32x320_64aE:
  s_and_b32 s1, s1, 0xffff
  s_load_dwordx2 s[8:9], s[0:1], 0x0
  s_load_dwordx2 s[20:21], s[0:1], 0x10
  s_load_dwordx2 s[24:25], s[0:1], 0x20
  s_load_dwordx2 s[50:51], s[0:1], 0x30
  s_load_dwordx2 s[12:13], s[0:1], 0x40
  s_load_dwordx2 s[28:29], s[0:1], 0x50
  s_load_dwordx2 s[32:33], s[0:1], 0x60
  s_load_dwordx2 s[16:17], s[0:1], 0x70
  s_load_dwordx2 s[36:37], s[0:1], 0x80
  s_load_dwordx2 s[44:45], s[0:1], 0x90
  s_load_dwordx2 s[40:41], s[0:1], 0xa0
  s_load_dwordx2 s[46:47], s[0:1], 0xb0
  s_load_dword s64, s[0:1], 0xc0
  s_load_dword s65, s[0:1], 0xd0
  s_load_dword s66, s[0:1], 0xe0
  s_load_dword s67, s[0:1], 0xf0
  s_load_dword s68, s[0:1], 0x100
  s_load_dword s69, s[0:1], 0x110
  s_load_dword s70, s[0:1], 0x120
  s_load_dword s71, s[0:1], 0x130
  s_load_dword s72, s[0:1], 0x140
  s_load_dword s73, s[0:1], 0x150
  s_load_dword s74, s[0:1], 0x160
  s_load_dword s75, s[0:1], 0x170
  s_load_dword s76, s[0:1], 0x180
  v_lshrrev_b32 v1, 0xa, v0
  v_lshrrev_b32 v2, 0xa, v1
  v_and_b32 v2, 0x3ff, v2
  v_and_b32 v1, 0x3ff, v1
  v_and_b32 v0, 0x3ff, v0
  v_lshrrev_b32 v3, 0x6, v0
  v_and_b32 v0, 0x3f, v0
  s_mov_b32 s2, s2
  s_mov_b32 s3, s3
  s_mov_b32 s4, s4
  v_readfirstlane_b32 s7, v3
  s_waitcnt lgkmcnt(0)
  s_and_b32 s51, s51, 0xffff
  s_load_dword s50, s[50:51], 0x0
  s_and_b32 s45, s45, 0xffff
  s_and_b32 s47, s47, 0xffff
  s_and_b32 s9, s9, 0xffff
  s_mul_i32 s60, s66, s68
  s_mul_i32 s61, s66, 0x4
  s_mov_b32 s22, s60
  s_mov_b32 s26, 0xfffffff0
  s_mov_b32 s14, 0xfffffff0
  s_mov_b32 s42, 0xfffffff0
  s_mov_b32 s30, 0xfffffff0
  s_mov_b32 s34, 0xfffffff0
  s_mov_b32 s38, 0xfffffff0
  s_mov_b32 s18, 0xfffffff0
  s_mov_b32 s23, 0x20000
  s_mov_b32 s27, 0x20000
  s_mov_b32 s15, 0x20000
  s_mov_b32 s43, 0x20000
  s_mov_b32 s31, 0x20000
  s_mov_b32 s35, 0x20000
  s_mov_b32 s39, 0x20000
  s_mov_b32 s19, 0x20000
  s_and_b32 s21, s21, 0xffff
  s_and_b32 s25, s25, 0xffff
  s_and_b32 s13, s13, 0xffff
  s_and_b32 s41, s41, 0xffff
  s_and_b32 s29, s29, 0xffff
  s_and_b32 s33, s33, 0xffff
  s_and_b32 s37, s37, 0xffff
  s_and_b32 s17, s17, 0xffff
  s_or_b32 s21, s21, 0x40000
  s_or_b32 s25, s25, 0x40000
  s_or_b32 s13, s13, 0x40000
  s_or_b32 s41, s41, 0x40000
  s_or_b32 s29, s29, 0x40000
  s_or_b32 s33, s33, 0x40000
  s_or_b32 s37, s37, 0x40000
  s_or_b32 s17, s17, 0x40000
  v_accvgpr_write_b32 acc159, 0x0
  v_mov_b32 v255, 0x0
  s_waitcnt lgkmcnt(0)
  s_mul_i32 s60, s3, 0x20
  s_cmp_lt_i32 s60, s50
  s_cbranch_scc0 code_exit
  s_mov_b32 s80, 0x0
  s_mov_b32 s81, s64
  s_mul_i32 s60, s3, 0x4
  s_add_u32 s46, s60, s46
  s_addc_u32 s47, 0x0, s47
  s_load_dword s5, s[46:47], 0x0
  s_mul_i32 s60, s3, 0x20
  s_mul_i32 s60, 0x4, s60
  v_and_b32 v62, 0xf, v0
  v_lshlrev_b32 v62, 0x2, v62
  v_add_u32 v62, s60, v62
  v_mov_b32 v63, 0x0
  global_load_dword v7, v62, s[44:45]
  v_add_u32 v62, 0x40, v62
  global_load_dword v8, v62, s[44:45]
  s_mul_i32 s60, s3, 0x20
  s_add_u32 s60, s7, s60
  s_mul_i32 s60, 0x4, s60
  s_add_u32 s44, s60, s44
  s_addc_u32 s45, 0x0, s45
  s_load_dword s82, s[44:45], 0x0
  s_load_dword s83, s[44:45], 0x10
  s_load_dword s84, s[44:45], 0x20
  s_load_dword s85, s[44:45], 0x30
  s_load_dword s86, s[44:45], 0x40
  s_load_dword s87, s[44:45], 0x50
  s_load_dword s88, s[44:45], 0x60
  s_load_dword s89, s[44:45], 0x70
  s_waitcnt lgkmcnt(0)
  v_lshlrev_b32 v62, 0x2, v0
  s_and_b32 s82, s82, 0xffffff
  s_mul_i32 s60, s82, s68
  v_add_u32_e64 v40, v62, s60
  s_and_b32 s83, s83, 0xffffff
  s_mul_i32 s60, s83, s68
  v_add_u32_e64 v41, v62, s60
  s_and_b32 s84, s84, 0xffffff
  s_mul_i32 s60, s84, s68
  v_add_u32_e64 v42, v62, s60
  s_and_b32 s85, s85, 0xffffff
  s_mul_i32 s60, s85, s68
  v_add_u32_e64 v43, v62, s60
  s_and_b32 s86, s86, 0xffffff
  s_mul_i32 s60, s86, s68
  v_add_u32_e64 v44, v62, s60
  s_and_b32 s87, s87, 0xffffff
  s_mul_i32 s60, s87, s68
  v_add_u32_e64 v45, v62, s60
  s_and_b32 s88, s88, 0xffffff
  s_mul_i32 s60, s88, s68
  v_add_u32_e64 v46, v62, s60
  s_and_b32 s89, s89, 0xffffff
  s_mul_i32 s60, s89, s68
  v_add_u32_e64 v47, v62, s60
  v_lshlrev_b32 v62, 0x2, v0
  s_mul_i32 s60, s82, s71
  v_add_u32_e64 v82, v62, s60
  v_mov_b32 v83, 0x0
  s_mul_i32 s60, s83, s71
  v_add_u32_e64 v84, v62, s60
  v_mov_b32 v85, 0x0
  s_mul_i32 s60, s84, s71
  v_add_u32_e64 v86, v62, s60
  v_mov_b32 v87, 0x0
  s_mul_i32 s60, s85, s71
  v_add_u32_e64 v88, v62, s60
  v_mov_b32 v89, 0x0
  s_mul_i32 s60, s86, s71
  v_add_u32_e64 v90, v62, s60
  v_mov_b32 v91, 0x0
  s_mul_i32 s60, s87, s71
  v_add_u32_e64 v92, v62, s60
  v_mov_b32 v93, 0x0
  s_mul_i32 s60, s88, s71
  v_add_u32_e64 v94, v62, s60
  v_mov_b32 v95, 0x0
  s_mul_i32 s60, s89, s71
  v_add_u32_e64 v96, v62, s60
  v_mov_b32 v97, 0x0
  s_mul_i32 s60, s7, 0x820
  s_add_u32 s50, 0x0, s60
  s_add_u32 s51, 0x2480, s50
  v_lshrrev_b32 v62, 0x4, v0
  v_lshlrev_b32 v63, 0x2, v62
  v_and_b32 v62, 0xf, v0
  v_lshrrev_b32 v64, 0x2, v62
  v_lshlrev_b32 v64, 0x6, v64
  v_add_u32 v63, v64, v63
  v_and_b32 v62, 0x3, v0
  v_mul_i32_i24 v64, 0x208, v62
  v_add_u32 v63, v64, v63
  v_lshlrev_b32 v2, 0x2, v63
  s_mul_i32 s60, s2, 0x140
  s_mul_i32 s60, s60, s69
  s_mul_i32 s61, s5, s72
  s_add_u32 s60, s61, s60
  s_add_u32 s24, s60, s24
  s_addc_u32 s25, 0x0, s25
  s_mul_i32 s60, s7, 0x10
  s_mul_i32 s60, s60, s69
  v_lshlrev_b32 v48, 0x4, v0
  v_add_u32 v48, s60, v48
  s_mul_i32 s60, 0x40, s69
  v_add_u32 v49, s60, v48
  v_add_u32 v50, s60, v49
  v_add_u32 v51, s60, v50
  v_add_u32 v52, s60, v51
  s_mov_b32 s92, s24
  s_mov_b32 s93, s25
  s_mov_b32 s94, s26
  s_mov_b32 s95, s27
  s_mul_i32 s60, s69, s65
  s_add_u32 s92, s92, s60
  s_addc_u32 s93, s93, 0x0
  s_mul_i32 s60, s2, 0x1400
  s_mul_i32 s61, s5, s73
  s_add_u32 s60, s61, s60
  s_add_u32 s12, s12, s60
  s_addc_u32 s13, s13, 0x0
  s_mul_i32 s60, s7, 0x10
  s_mul_i32 s60, s60, s70
  v_lshlrev_b32 v53, 0x4, v0
  v_add_u32 v53, s60, v53
  s_mul_i32 s60, 0x40, s70
  v_add_u32 v54, s60, v53
  v_add_u32 v55, s60, v54
  v_add_u32 v56, s60, v55
  s_mul_i32 s60, s70, 0x100
  s_mov_b32 s78, 0x400
  s_mul_i32 s61, s78, 0x4
  s_sub_u32 s56, s60, s61
  s_mul_i32 s60, s3, 0x20
  s_mul_i32 s60, 0x4, s60
  s_add_u32 s40, s40, s60
  s_addc_u32 s41, s41, 0x0
  v_and_b32 v62, 0xf, v0
  v_lshlrev_b32 v9, 0x2, v62
  v_add_u32 v10, 0x40, v9
  s_lshr_b32 s60, s64, 0x7
  s_mul_i32 s61, s60, 0x4
  v_and_b32_sdwa v11, v0, 0x3
  v_mul_i32_i24_sdwa v11, v11, s61
  v_and_b32_sdwa v62, v0, 0x7
  v_lshrrev_b32 v62, 0x2, v62
  v_mul_i32_i24 v62, 0x4, v62
  v_add_u32 v11, v11, v62
  s_lshr_b32 s60, s65, 0x7
  s_mul_i32 s60, s60, s61
  v_add_u32_sdwa v13, v11, s60
  s_mov_b32 s4, 0x8
  s_mul_i32 s60, s2, 0x140
  s_lshr_b32 s60, s60, 0x7
  s_mul_i32 s60, s60, s61
  s_mul_i32 s61, s5, s74
  s_add_u32 s61, s61, s60
  s_add_u32 s32, s32, s61
  s_addc_u32 s33, s33, 0x0
  s_lshr_b32 s60, s65, 0x7
  s_mul_i32 s61, s60, 0x4
  s_mul_i32 s60, s2, 0x140
  s_lshr_b32 s60, s60, 0x7
  s_mul_i32 s60, s60, 0x4
  v_and_b32_sdwa v6, v0, 0x1
  v_mul_i32_i24_sdwa v6, v6, s61
  v_and_b32_sdwa v62, v0, 0x7
  v_lshrrev_b32 v62, 0x1, v62
  v_mul_i32_i24 v62, 0x4, v62
  v_add_i32 v6, v6, v62
  v_add_i32 v6, v6, s60
  s_mul_i32 s60, s5, s75
  s_add_u32 s16, s16, s60
  s_addc_u32 s17, s17, 0x0
  s_mov_b32 s57, 0x100
  s_mov_b32 s58, 0x1000
  s_mul_i32 s79, 0x2, s61
  s_mov_b32 s59, 0x0
  s_mov_b32 s90, s58
  s_mov_b32 s52, 0x7060302
  s_mov_b32 s53, 0x400
  s_mov_b32 s54, 0x40100
  s_mov_b32 s55, 0x4020100
  s_mov_b32 s6, 0x3fb8aa3b
  s_mov_b32 s77, 0xbd92220c
  s_mov_b32 m0, s50
  v_mov_b32 v1, 0xbfcc4231
  v_mov_b32 v58, 0xffff0000
  v_mov_b32 v59, 0x7fff0000
  v_mov_b32 v60, 0x7fff
  s_waitcnt vmcnt(0) & expcnt(0) & lgkmcnt(0)
  v_and_b32 v7, 0xffffff, v7
  v_and_b32 v8, 0xffffff, v8
  v_lshlrev_b32 v7, 0x2, v7
  v_lshlrev_b32 v8, 0x2, v8
  s_lshr_b32 s60, s7, 0x1
  s_lshl_b32 s3, s66, 0x2
  s_mul_i32 s60, s60, s3
  s_add_u32 s28, s28, s60
  s_addc_u32 s29, 0x0, s29
  s_mov_b32 s30, s3
  s_lshl_b32 s3, s3, 0x1
  s_and_b32 s61, s7, 0x1
  s_cmp_eq_u32 s61, 0x1
  s_cselect_b32 s60, 0x0, 0x1
  v_mul_i32_i24_sdwa v62, v7, s60
  v_mul_i32_i24_sdwa v63, v8, s61
  v_add_u32 v62, v62, v63
  v_mov_b32 v7, v62
  s_mul_i32 s60, s7, 0x100
  s_sub_u32 s61, 0x4, s7
  s_mul_i32 s61, s61, 0x820
  s_add_u32 s76, s60, s61
  v_lshlrev_b32 v3, 0x2, v0
  buffer_load_dword v23, v11, s[32:35], 0x0 offen
  buffer_load_dword v25, v9, s[40:43], 0x0 offen
  buffer_load_dword v26, v10, s[40:43], 0x0 offen
  buffer_load_dword v40, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x100, s50
  buffer_load_dword v41, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x200, s50
  buffer_load_dword v42, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x300, s50
  buffer_load_dword v43, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x400, s50
  buffer_load_dword v44, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x500, s50
  buffer_load_dword v45, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x600, s50
  buffer_load_dword v46, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x700, s50
  buffer_load_dword v47, s[20:23], 0x0 offen lds
  s_add_u32 m0, s50, s76
  buffer_load_dword v7, s[28:31], 0x0 offen lds
  s_add_u32 m0, 0x0, s51
  s_add_u32 s20, s20, s57
  s_addc_u32 s21, s21, 0x0
  s_add_u32 s28, s28, s3
  s_addc_u32 s29, s29, 0x0
  buffer_load_dwordx4 acc[0:3], v48, s[24:27], 0x0 offen offset:0
  buffer_load_dwordx4 acc[4:7], v48, s[24:27], 0x0 offen offset:1024
  buffer_load_dwordx4 acc[16:19], v49, s[24:27], 0x0 offen offset:0
  buffer_load_dwordx4 acc[20:23], v49, s[24:27], 0x0 offen offset:1024
  buffer_load_dwordx4 acc[32:35], v50, s[24:27], 0x0 offen offset:0
  buffer_load_dwordx4 acc[36:39], v50, s[24:27], 0x0 offen offset:1024
  buffer_load_dwordx4 acc[48:51], v51, s[24:27], 0x0 offen offset:0
  buffer_load_dwordx4 acc[52:55], v51, s[24:27], 0x0 offen offset:1024
  buffer_load_dwordx4 acc[64:67], v52, s[24:27], 0x0 offen offset:0
  buffer_load_dwordx4 acc[68:71], v52, s[24:27], 0x0 offen offset:1024
  buffer_load_dwordx4 acc[8:11], v48, s[24:27], 0x0 offen offset:2048
  buffer_load_dwordx4 acc[12:15], v48, s[24:27], 0x0 offen offset:3072
  buffer_load_dwordx4 acc[24:27], v49, s[24:27], 0x0 offen offset:2048
  buffer_load_dwordx4 acc[28:31], v49, s[24:27], 0x0 offen offset:3072
  buffer_load_dwordx4 acc[40:43], v50, s[24:27], 0x0 offen offset:2048
  buffer_load_dwordx4 acc[44:47], v50, s[24:27], 0x0 offen offset:3072
  buffer_load_dwordx4 acc[56:59], v51, s[24:27], 0x0 offen offset:2048
  buffer_load_dwordx4 acc[60:63], v51, s[24:27], 0x0 offen offset:3072
  buffer_load_dwordx4 acc[72:75], v52, s[24:27], 0x0 offen offset:2048
  buffer_load_dwordx4 acc[76:79], v52, s[24:27], 0x0 offen offset:3072
  s_add_u32 s24, s24, s58
  s_addc_u32 s25, s25, 0x0
  v_mov_b32 v146, 0x0
  v_mov_b32 v147, 0x0
  v_mov_b32 v148, 0x0
  v_mov_b32 v149, 0x0
  v_mov_b32 v150, 0x0
  v_mov_b32 v151, 0x0
  v_mov_b32 v152, 0x0
  v_mov_b32 v153, 0x0
  v_mov_b32 v154, 0x0
  v_mov_b32 v155, 0x0
  v_mov_b32 v156, 0x0
  v_mov_b32 v157, 0x0
  v_mov_b32 v158, 0x0
  v_mov_b32 v159, 0x0
  v_mov_b32 v160, 0x0
  v_mov_b32 v161, 0x0
  v_mov_b32 v162, 0x0
  v_mov_b32 v163, 0x0
  v_mov_b32 v164, 0x0
  v_mov_b32 v165, 0x0
  v_mov_b32 v166, 0x0
  v_mov_b32 v167, 0x0
  v_mov_b32 v168, 0x0
  v_mov_b32 v169, 0x0
  v_mov_b32 v170, 0x0
  v_mov_b32 v171, 0x0
  v_mov_b32 v172, 0x0
  v_mov_b32 v173, 0x0
  v_mov_b32 v174, 0x0
  v_mov_b32 v175, 0x0
  v_mov_b32 v176, 0x0
  v_mov_b32 v177, 0x0
  v_mov_b32 v178, 0x0
  v_mov_b32 v179, 0x0
  v_mov_b32 v180, 0x0
  v_mov_b32 v181, 0x0
  v_mov_b32 v182, 0x0
  v_mov_b32 v183, 0x0
  v_mov_b32 v184, 0x0
  v_mov_b32 v185, 0x0
  v_mov_b32 v66, 0x0
  v_mov_b32 v67, 0x0
  v_mov_b32 v68, 0x0
  v_mov_b32 v69, 0x0
  v_mov_b32 v70, 0x0
  v_mov_b32 v71, 0x0
  v_mov_b32 v72, 0x0
  v_mov_b32 v73, 0x0
  v_mov_b32 v74, 0x0
  v_mov_b32 v75, 0x0
  v_mov_b32 v76, 0x0
  v_mov_b32 v77, 0x0
  v_mov_b32 v78, 0x0
  v_mov_b32 v79, 0x0
  v_mov_b32 v80, 0x0
  v_mov_b32 v81, 0x0
  v_mov_b32 v82, 0x0
  v_mov_b32 v83, 0x0
  v_mov_b32 v84, 0x0
  v_mov_b32 v85, 0x0
  v_mov_b32 v86, 0x0
  v_mov_b32 v87, 0x0
  v_mov_b32 v88, 0x0
  v_mov_b32 v89, 0x0
  v_mov_b32 v90, 0x0
  v_mov_b32 v91, 0x0
  v_mov_b32 v92, 0x0
  v_mov_b32 v93, 0x0
  v_mov_b32 v94, 0x0
  v_mov_b32 v95, 0x0
  v_mov_b32 v96, 0x0
  v_mov_b32 v97, 0x0
  v_mov_b32 v98, 0x0
  v_mov_b32 v99, 0x0
  v_mov_b32 v100, 0x0
  v_mov_b32 v101, 0x0
  v_mov_b32 v102, 0x0
  v_mov_b32 v103, 0x0
  v_mov_b32 v104, 0x0
  v_mov_b32 v105, 0x0
  v_mov_b32 v106, 0x0
  v_mov_b32 v107, 0x0
  v_mov_b32 v108, 0x0
  v_mov_b32 v109, 0x0
  v_mov_b32 v110, 0x0
  v_mov_b32 v111, 0x0
  v_mov_b32 v112, 0x0
  v_mov_b32 v113, 0x0
  v_mov_b32 v114, 0x0
  v_mov_b32 v115, 0x0
  v_mov_b32 v116, 0x0
  v_mov_b32 v117, 0x0
  v_mov_b32 v118, 0x0
  v_mov_b32 v119, 0x0
  v_mov_b32 v120, 0x0
  v_mov_b32 v121, 0x0
  v_mov_b32 v122, 0x0
  v_mov_b32 v123, 0x0
  v_mov_b32 v124, 0x0
  v_mov_b32 v125, 0x0
  v_mov_b32 v126, 0x0
  v_mov_b32 v127, 0x0
  v_mov_b32 v128, 0x0
  v_mov_b32 v129, 0x0
  v_mov_b32 v130, 0x0
  v_mov_b32 v131, 0x0
  v_mov_b32 v132, 0x0
  v_mov_b32 v133, 0x0
  v_mov_b32 v134, 0x0
  v_mov_b32 v135, 0x0
  v_mov_b32 v136, 0x0
  v_mov_b32 v137, 0x0
  v_mov_b32 v138, 0x0
  v_mov_b32 v139, 0x0
  v_mov_b32 v140, 0x0
  v_mov_b32 v141, 0x0
  v_mov_b32 v142, 0x0
  v_mov_b32 v143, 0x0
  v_mov_b32 v144, 0x0
  v_mov_b32 v145, 0x0
  v_lshrrev_b32 v62, 0x4, v0
  v_mul_i32_i24 v4, 0x22, v62
  v_and_b32 v62, 0xf, v0
  v_mul_i32_i24 v63, 0x2, v62
  v_add_u32 v4, v63, v4
  s_mul_i32 s60, s7, 0x88
  v_add_u32 v4, s60, v4
  v_lshlrev_b32 v4, 0x2, v4
  v_lshrrev_b32 v62, 0x1, v0
  v_mul_i32_i24 v5, 0x22, v62
  v_and_b32 v63, 0x1, v0
  v_add_u32 v5, v63, v5
  s_mul_i32 s60, s7, 0x2
  v_add_u32 v5, s60, v5
  v_lshlrev_b32 v5, 0x2, v5
  s_waitcnt vmcnt(20)
  s_barrier
  ds_read_b128 v[192:195], v2 offset:0
  ds_read_b128 v[196:199], v2 offset:64
  ds_read_b128 v[200:203], v2 offset:128
  ds_read_b128 v[204:207], v2 offset:192
  ds_read_b128 v[208:211], v2 offset:1024
  ds_read_b128 v[212:215], v2 offset:1088
  ds_read_b128 v[216:219], v2 offset:1152
  ds_read_b128 v[220:223], v2 offset:1216
  ds_read_b32 v15, v3 offset:8320
  ds_read_b32 v16, v3 offset:8576
  ds_read_b32 v17, v3 offset:8832
  ds_read_b32 v18, v3 offset:9088
  s_and_b32 s60, s2, 0x1
  s_cmp_eq_u32 s60, 0x0
  s_cbranch_scc0 label_tg_odd
  s_cmp_lt_i32 s7, 0x2
  s_cbranch_scc0 label_gemm0_pi1
  label_gemm0_pi0:
  s_waitcnt vmcnt(12) & lgkmcnt(0)
  s_barrier
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[0:1], v[192:193], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[2:3], v[194:195], v[106:109]
  buffer_load_dwordx4 acc[80:83], v48, s[92:95], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[4:5], v[196:197], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[6:7], v[198:199], v[106:109]
  buffer_load_dword v40, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x100, s51
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[0:1], v[208:209], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[2:3], v[210:211], v[110:113]
  buffer_load_dwordx4 acc[84:87], v48, s[92:95], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[4:5], v[212:213], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[6:7], v[214:215], v[110:113]
  buffer_load_dword v41, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x200, s51
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[16:17], v[192:193], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[18:19], v[194:195], v[114:117]
  buffer_load_dwordx4 acc[96:99], v49, s[92:95], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[20:21], v[196:197], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[22:23], v[198:199], v[114:117]
  buffer_load_dword v42, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x300, s51
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[16:17], v[208:209], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[18:19], v[210:211], v[118:121]
  buffer_load_dwordx4 acc[100:103], v49, s[92:95], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[20:21], v[212:213], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[22:23], v[214:215], v[118:121]
  buffer_load_dword v43, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x400, s51
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[32:33], v[192:193], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[34:35], v[194:195], v[122:125]
  buffer_load_dwordx4 acc[112:115], v50, s[92:95], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[36:37], v[196:197], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[38:39], v[198:199], v[122:125]
  buffer_load_dword v44, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x500, s51
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[32:33], v[208:209], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[34:35], v[210:211], v[126:129]
  buffer_load_dwordx4 acc[116:119], v50, s[92:95], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[36:37], v[212:213], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[38:39], v[214:215], v[126:129]
  buffer_load_dword v45, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x600, s51
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[48:49], v[192:193], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[50:51], v[194:195], v[130:133]
  buffer_load_dwordx4 acc[128:131], v51, s[92:95], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[52:53], v[196:197], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[54:55], v[198:199], v[130:133]
  buffer_load_dword v46, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x700, s51
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[48:49], v[208:209], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[50:51], v[210:211], v[134:137]
  buffer_load_dwordx4 acc[132:135], v51, s[92:95], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[52:53], v[212:213], v[134:137]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[54:55], v[214:215], v[134:137]
  buffer_load_dword v47, s[20:23], 0x0 offen lds
  s_add_u32 m0, s51, s76
  s_waitcnt vmcnt(26)
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[64:65], v[192:193], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[66:67], v[194:195], v[138:141]
  buffer_load_dwordx4 acc[144:147], v52, s[92:95], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[68:69], v[196:197], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[70:71], v[198:199], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[64:65], v[208:209], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[66:67], v[210:211], v[142:145]
  buffer_load_dwordx4 acc[148:151], v52, s[92:95], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[68:69], v[212:213], v[142:145]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[70:71], v[214:215], v[142:145]
  buffer_load_dword v7, s[28:31], 0x0 offen lds
  s_add_u32 m0, 0x0, s50
  buffer_load_dword v24, v13, s[32:35], 0x0 offen
  v_mul_f32_dpp v62, v23, v15 row_newbcast:0
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[146:147], v[106:107], v[62:63], v[146:147]
  v_pk_fma_f32 v[148:149], v[108:109], v[62:63], v[148:149]
  v_pk_fma_f32 v[154:155], v[114:115], v[62:63], v[154:155]
  v_pk_fma_f32 v[156:157], v[116:117], v[62:63], v[156:157]
  v_mul_f32_dpp v62, v23, v15 row_newbcast:1
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[162:163], v[122:123], v[62:63], v[162:163]
  v_pk_fma_f32 v[164:165], v[124:125], v[62:63], v[164:165]
  v_pk_fma_f32 v[170:171], v[130:131], v[62:63], v[170:171]
  v_pk_fma_f32 v[172:173], v[132:133], v[62:63], v[172:173]
  v_mul_f32_dpp v62, v23, v15 row_newbcast:2
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[178:179], v[138:139], v[62:63], v[178:179]
  v_pk_fma_f32 v[180:181], v[140:141], v[62:63], v[180:181]
  v_mul_f32_dpp v62, v23, v16 row_newbcast:0
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[150:151], v[110:111], v[62:63], v[150:151]
  v_pk_fma_f32 v[152:153], v[112:113], v[62:63], v[152:153]
  v_pk_fma_f32 v[158:159], v[118:119], v[62:63], v[158:159]
  v_pk_fma_f32 v[160:161], v[120:121], v[62:63], v[160:161]
  v_mul_f32_dpp v62, v23, v16 row_newbcast:1
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[166:167], v[126:127], v[62:63], v[166:167]
  v_pk_fma_f32 v[168:169], v[128:129], v[62:63], v[168:169]
  v_pk_fma_f32 v[174:175], v[134:135], v[62:63], v[174:175]
  v_pk_fma_f32 v[176:177], v[136:137], v[62:63], v[176:177]
  v_mul_f32_dpp v62, v23, v16 row_newbcast:2
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[182:183], v[142:143], v[62:63], v[182:183]
  v_pk_fma_f32 v[184:185], v[144:145], v[62:63], v[184:185]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[8:9], v[200:201], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[10:11], v[202:203], v[106:109]
  buffer_load_dwordx4 acc[88:91], v48, s[92:95], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[12:13], v[204:205], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[14:15], v[206:207], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[8:9], v[216:217], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[10:11], v[218:219], v[110:113]
  buffer_load_dwordx4 acc[92:95], v48, s[92:95], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[12:13], v[220:221], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[14:15], v[222:223], v[110:113]
  s_waitcnt vmcnt(26)
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[24:25], v[200:201], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[26:27], v[202:203], v[114:117]
  buffer_load_dwordx4 acc[104:107], v49, s[92:95], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[28:29], v[204:205], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[30:31], v[206:207], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[24:25], v[216:217], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[26:27], v[218:219], v[118:121]
  buffer_load_dwordx4 acc[108:111], v49, s[92:95], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[28:29], v[220:221], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[30:31], v[222:223], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[40:41], v[200:201], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[42:43], v[202:203], v[122:125]
  buffer_load_dwordx4 acc[120:123], v50, s[92:95], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[44:45], v[204:205], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[46:47], v[206:207], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[40:41], v[216:217], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[42:43], v[218:219], v[126:129]
  buffer_load_dwordx4 acc[124:127], v50, s[92:95], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[44:45], v[220:221], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[46:47], v[222:223], v[126:129]
  s_waitcnt vmcnt(26)
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[56:57], v[200:201], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[58:59], v[202:203], v[130:133]
  buffer_load_dwordx4 acc[136:139], v51, s[92:95], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[60:61], v[204:205], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[62:63], v[206:207], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[56:57], v[216:217], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[58:59], v[218:219], v[134:137]
  buffer_load_dwordx4 acc[140:143], v51, s[92:95], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[60:61], v[220:221], v[134:137]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[62:63], v[222:223], v[134:137]
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[72:73], v[200:201], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[74:75], v[202:203], v[138:141]
  buffer_load_dwordx4 acc[152:155], v52, s[92:95], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[76:77], v[204:205], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[78:79], v[206:207], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[72:73], v[216:217], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[74:75], v[218:219], v[142:145]
  buffer_load_dwordx4 acc[156:159], v52, s[92:95], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[76:77], v[220:221], v[142:145]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[78:79], v[222:223], v[142:145]
  v_mul_f32_dpp v62, v23, v17 row_newbcast:4
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[146:147], v[106:107], v[62:63], v[146:147]
  v_pk_fma_f32 v[148:149], v[108:109], v[62:63], v[148:149]
  v_pk_fma_f32 v[154:155], v[114:115], v[62:63], v[154:155]
  v_pk_fma_f32 v[156:157], v[116:117], v[62:63], v[156:157]
  v_mul_f32_dpp v62, v23, v17 row_newbcast:5
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[162:163], v[122:123], v[62:63], v[162:163]
  v_pk_fma_f32 v[164:165], v[124:125], v[62:63], v[164:165]
  v_pk_fma_f32 v[170:171], v[130:131], v[62:63], v[170:171]
  v_pk_fma_f32 v[172:173], v[132:133], v[62:63], v[172:173]
  v_mul_f32_dpp v62, v23, v17 row_newbcast:6
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[178:179], v[138:139], v[62:63], v[178:179]
  v_pk_fma_f32 v[180:181], v[140:141], v[62:63], v[180:181]
  v_mul_f32_dpp v62, v23, v18 row_newbcast:4
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[150:151], v[110:111], v[62:63], v[150:151]
  v_pk_fma_f32 v[152:153], v[112:113], v[62:63], v[152:153]
  v_pk_fma_f32 v[158:159], v[118:119], v[62:63], v[158:159]
  v_pk_fma_f32 v[160:161], v[120:121], v[62:63], v[160:161]
  v_mul_f32_dpp v62, v23, v18 row_newbcast:5
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[166:167], v[126:127], v[62:63], v[166:167]
  v_pk_fma_f32 v[168:169], v[128:129], v[62:63], v[168:169]
  v_pk_fma_f32 v[174:175], v[134:135], v[62:63], v[174:175]
  v_pk_fma_f32 v[176:177], v[136:137], v[62:63], v[176:177]
  v_mul_f32_dpp v62, v23, v18 row_newbcast:6
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[182:183], v[142:143], v[62:63], v[182:183]
  v_pk_fma_f32 v[184:185], v[144:145], v[62:63], v[184:185]
  s_add_u32 s60, 0x100, s80
  s_cmp_lt_u32 s60, s81
  s_cselect_b32 s4, s4, 0x0
  s_add_u32 s32, s32, s4
  s_addc_u32 s33, s33, 0x0
  s_waitcnt vmcnt(12)
  s_barrier
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[80:81], v[192:193], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[82:83], v[194:195], v[106:109]
  buffer_load_dwordx4 acc[0:3], v48, s[24:27], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[84:85], v[196:197], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[86:87], v[198:199], v[106:109]
  buffer_load_dword v23, v11, s[32:35], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[80:81], v[208:209], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[82:83], v[210:211], v[110:113]
  buffer_load_dwordx4 acc[4:7], v48, s[24:27], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[84:85], v[212:213], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[86:87], v[214:215], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[96:97], v[192:193], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[98:99], v[194:195], v[114:117]
  buffer_load_dwordx4 acc[16:19], v49, s[24:27], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[100:101], v[196:197], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[102:103], v[198:199], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[96:97], v[208:209], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[98:99], v[210:211], v[118:121]
  buffer_load_dwordx4 acc[20:23], v49, s[24:27], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[100:101], v[212:213], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[102:103], v[214:215], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[112:113], v[192:193], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[114:115], v[194:195], v[122:125]
  buffer_load_dwordx4 acc[32:35], v50, s[24:27], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[116:117], v[196:197], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[118:119], v[198:199], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[112:113], v[208:209], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[114:115], v[210:211], v[126:129]
  buffer_load_dwordx4 acc[36:39], v50, s[24:27], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[116:117], v[212:213], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[118:119], v[214:215], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[128:129], v[192:193], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[130:131], v[194:195], v[130:133]
  buffer_load_dwordx4 acc[48:51], v51, s[24:27], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[132:133], v[196:197], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[134:135], v[198:199], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[128:129], v[208:209], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[130:131], v[210:211], v[134:137]
  buffer_load_dwordx4 acc[52:55], v51, s[24:27], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[132:133], v[212:213], v[134:137]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[134:135], v[214:215], v[134:137]
  s_waitcnt vmcnt(17)
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[144:145], v[192:193], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[146:147], v[194:195], v[138:141]
  buffer_load_dwordx4 acc[64:67], v52, s[24:27], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[148:149], v[196:197], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[150:151], v[198:199], v[138:141]
  ds_read_b128 v[224:227], v2 offset:9344
  ds_read_b32 v19, v3 offset:17664
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[144:145], v[208:209], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[146:147], v[210:211], v[142:145]
  buffer_load_dwordx4 acc[68:71], v52, s[24:27], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[148:149], v[212:213], v[142:145]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[150:151], v[214:215], v[142:145]
  ds_read_b128 v[228:231], v2 offset:9408
  ds_read_b32 v20, v3 offset:17920
  v_mul_f32_dpp v62, v24, v15 row_newbcast:0
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[66:67], v[106:107], v[62:63], v[66:67]
  v_pk_fma_f32 v[68:69], v[108:109], v[62:63], v[68:69]
  v_pk_fma_f32 v[74:75], v[114:115], v[62:63], v[74:75]
  v_pk_fma_f32 v[76:77], v[116:117], v[62:63], v[76:77]
  v_mul_f32_dpp v62, v24, v15 row_newbcast:1
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[82:83], v[122:123], v[62:63], v[82:83]
  v_pk_fma_f32 v[84:85], v[124:125], v[62:63], v[84:85]
  v_pk_fma_f32 v[90:91], v[130:131], v[62:63], v[90:91]
  v_pk_fma_f32 v[92:93], v[132:133], v[62:63], v[92:93]
  v_mul_f32_dpp v62, v24, v15 row_newbcast:2
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[98:99], v[138:139], v[62:63], v[98:99]
  v_pk_fma_f32 v[100:101], v[140:141], v[62:63], v[100:101]
  v_mul_f32_dpp v62, v24, v16 row_newbcast:0
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[70:71], v[110:111], v[62:63], v[70:71]
  v_pk_fma_f32 v[72:73], v[112:113], v[62:63], v[72:73]
  v_pk_fma_f32 v[78:79], v[118:119], v[62:63], v[78:79]
  v_pk_fma_f32 v[80:81], v[120:121], v[62:63], v[80:81]
  v_mul_f32_dpp v62, v24, v16 row_newbcast:1
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[86:87], v[126:127], v[62:63], v[86:87]
  v_pk_fma_f32 v[88:89], v[128:129], v[62:63], v[88:89]
  v_pk_fma_f32 v[94:95], v[134:135], v[62:63], v[94:95]
  v_pk_fma_f32 v[96:97], v[136:137], v[62:63], v[96:97]
  v_mul_f32_dpp v62, v24, v16 row_newbcast:2
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[102:103], v[142:143], v[62:63], v[102:103]
  v_pk_fma_f32 v[104:105], v[144:145], v[62:63], v[104:105]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[88:89], v[200:201], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[90:91], v[202:203], v[106:109]
  buffer_load_dwordx4 acc[8:11], v48, s[24:27], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[92:93], v[204:205], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[94:95], v[206:207], v[106:109]
  ds_read_b128 v[232:235], v2 offset:9472
  ds_read_b32 v21, v3 offset:18176
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[88:89], v[216:217], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[90:91], v[218:219], v[110:113]
  buffer_load_dwordx4 acc[12:15], v48, s[24:27], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[92:93], v[220:221], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[94:95], v[222:223], v[110:113]
  ds_read_b128 v[236:239], v2 offset:9536
  ds_read_b32 v22, v3 offset:18432
  s_waitcnt vmcnt(17)
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[104:105], v[200:201], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[106:107], v[202:203], v[114:117]
  buffer_load_dwordx4 acc[24:27], v49, s[24:27], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[108:109], v[204:205], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[110:111], v[206:207], v[114:117]
  ds_read_b128 v[240:243], v2 offset:10368
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[104:105], v[216:217], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[106:107], v[218:219], v[118:121]
  buffer_load_dwordx4 acc[28:31], v49, s[24:27], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[108:109], v[220:221], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[110:111], v[222:223], v[118:121]
  ds_read_b128 v[244:247], v2 offset:10432
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[120:121], v[200:201], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[122:123], v[202:203], v[122:125]
  buffer_load_dwordx4 acc[40:43], v50, s[24:27], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[124:125], v[204:205], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[126:127], v[206:207], v[122:125]
  ds_read_b128 v[248:251], v2 offset:10496
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[120:121], v[216:217], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[122:123], v[218:219], v[126:129]
  buffer_load_dwordx4 acc[44:47], v50, s[24:27], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[124:125], v[220:221], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[126:127], v[222:223], v[126:129]
  ds_read_b128 v[252:255], v2 offset:10560
  s_waitcnt vmcnt(17)
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[136:137], v[200:201], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[138:139], v[202:203], v[130:133]
  buffer_load_dwordx4 acc[56:59], v51, s[24:27], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[140:141], v[204:205], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[142:143], v[206:207], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[136:137], v[216:217], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[138:139], v[218:219], v[134:137]
  buffer_load_dwordx4 acc[60:63], v51, s[24:27], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[140:141], v[220:221], v[134:137]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[142:143], v[222:223], v[134:137]
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[152:153], v[200:201], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[154:155], v[202:203], v[138:141]
  buffer_load_dwordx4 acc[72:75], v52, s[24:27], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[156:157], v[204:205], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[158:159], v[206:207], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[152:153], v[216:217], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[154:155], v[218:219], v[142:145]
  buffer_load_dwordx4 acc[76:79], v52, s[24:27], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[156:157], v[220:221], v[142:145]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[158:159], v[222:223], v[142:145]
  v_mul_f32_dpp v62, v24, v17 row_newbcast:4
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[66:67], v[106:107], v[62:63], v[66:67]
  v_pk_fma_f32 v[68:69], v[108:109], v[62:63], v[68:69]
  v_pk_fma_f32 v[74:75], v[114:115], v[62:63], v[74:75]
  v_pk_fma_f32 v[76:77], v[116:117], v[62:63], v[76:77]
  v_mul_f32_dpp v62, v24, v17 row_newbcast:5
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[82:83], v[122:123], v[62:63], v[82:83]
  v_pk_fma_f32 v[84:85], v[124:125], v[62:63], v[84:85]
  v_pk_fma_f32 v[90:91], v[130:131], v[62:63], v[90:91]
  v_pk_fma_f32 v[92:93], v[132:133], v[62:63], v[92:93]
  v_mul_f32_dpp v62, v24, v17 row_newbcast:6
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[98:99], v[138:139], v[62:63], v[98:99]
  v_pk_fma_f32 v[100:101], v[140:141], v[62:63], v[100:101]
  v_mul_f32_dpp v62, v24, v18 row_newbcast:4
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[70:71], v[110:111], v[62:63], v[70:71]
  v_pk_fma_f32 v[72:73], v[112:113], v[62:63], v[72:73]
  v_pk_fma_f32 v[78:79], v[118:119], v[62:63], v[78:79]
  v_pk_fma_f32 v[80:81], v[120:121], v[62:63], v[80:81]
  v_mul_f32_dpp v62, v24, v18 row_newbcast:5
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[86:87], v[126:127], v[62:63], v[86:87]
  v_pk_fma_f32 v[88:89], v[128:129], v[62:63], v[88:89]
  v_pk_fma_f32 v[94:95], v[134:135], v[62:63], v[94:95]
  v_pk_fma_f32 v[96:97], v[136:137], v[62:63], v[96:97]
  v_mul_f32_dpp v62, v24, v18 row_newbcast:6
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[102:103], v[142:143], v[62:63], v[102:103]
  v_pk_fma_f32 v[104:105], v[144:145], v[62:63], v[104:105]
  s_add_u32 s60, 0x200, s80
  s_cmp_lt_u32 s60, s81
  s_cselect_b32 s57, s57, 0x0
  s_cselect_b32 s3, s3, 0x0
  s_add_u32 s60, 0x200, s80
  s_cmp_lt_u32 s60, s81
  s_cselect_b32 s58, s58, 0x0
  s_add_u32 s20, s20, s57
  s_addc_u32 s21, s21, 0x0
  s_add_u32 s28, s28, s3
  s_addc_u32 s29, s29, 0x0
  s_add_u32 s24, s24, s58
  s_addc_u32 s25, s25, 0x0
  s_add_u32 s92, s92, s90
  s_addc_u32 s93, s93, 0x0
  s_addk_i32 s80, 256
  s_cmp_lt_i32 s80, s81
  s_cbranch_scc0 label_actv_pi0
  s_waitcnt vmcnt(12) & lgkmcnt(0)
  s_barrier
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[0:1], v[224:225], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[2:3], v[226:227], v[106:109]
  buffer_load_dwordx4 acc[80:83], v48, s[92:95], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[4:5], v[228:229], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[6:7], v[230:231], v[106:109]
  buffer_load_dword v40, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x100, s50
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[0:1], v[240:241], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[2:3], v[242:243], v[110:113]
  buffer_load_dwordx4 acc[84:87], v48, s[92:95], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[4:5], v[244:245], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[6:7], v[246:247], v[110:113]
  buffer_load_dword v41, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x200, s50
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[16:17], v[224:225], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[18:19], v[226:227], v[114:117]
  buffer_load_dwordx4 acc[96:99], v49, s[92:95], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[20:21], v[228:229], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[22:23], v[230:231], v[114:117]
  buffer_load_dword v42, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x300, s50
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[16:17], v[240:241], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[18:19], v[242:243], v[118:121]
  buffer_load_dwordx4 acc[100:103], v49, s[92:95], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[20:21], v[244:245], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[22:23], v[246:247], v[118:121]
  buffer_load_dword v43, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x400, s50
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[32:33], v[224:225], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[34:35], v[226:227], v[122:125]
  buffer_load_dwordx4 acc[112:115], v50, s[92:95], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[36:37], v[228:229], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[38:39], v[230:231], v[122:125]
  buffer_load_dword v44, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x500, s50
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[32:33], v[240:241], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[34:35], v[242:243], v[126:129]
  buffer_load_dwordx4 acc[116:119], v50, s[92:95], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[36:37], v[244:245], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[38:39], v[246:247], v[126:129]
  buffer_load_dword v45, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x600, s50
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[48:49], v[224:225], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[50:51], v[226:227], v[130:133]
  buffer_load_dwordx4 acc[128:131], v51, s[92:95], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[52:53], v[228:229], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[54:55], v[230:231], v[130:133]
  buffer_load_dword v46, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x700, s50
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[48:49], v[240:241], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[50:51], v[242:243], v[134:137]
  buffer_load_dwordx4 acc[132:135], v51, s[92:95], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[52:53], v[244:245], v[134:137]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[54:55], v[246:247], v[134:137]
  buffer_load_dword v47, s[20:23], 0x0 offen lds
  s_add_u32 m0, s50, s76
  s_waitcnt vmcnt(26)
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[64:65], v[224:225], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[66:67], v[226:227], v[138:141]
  buffer_load_dwordx4 acc[144:147], v52, s[92:95], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[68:69], v[228:229], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[70:71], v[230:231], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[64:65], v[240:241], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[66:67], v[242:243], v[142:145]
  buffer_load_dwordx4 acc[148:151], v52, s[92:95], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[68:69], v[244:245], v[142:145]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[70:71], v[246:247], v[142:145]
  buffer_load_dword v7, s[28:31], 0x0 offen lds
  s_add_u32 m0, 0x0, s51
  buffer_load_dword v24, v13, s[32:35], 0x0 offen
  v_mul_f32_dpp v62, v23, v19 row_newbcast:0
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[146:147], v[106:107], v[62:63], v[146:147]
  v_pk_fma_f32 v[148:149], v[108:109], v[62:63], v[148:149]
  v_pk_fma_f32 v[154:155], v[114:115], v[62:63], v[154:155]
  v_pk_fma_f32 v[156:157], v[116:117], v[62:63], v[156:157]
  v_mul_f32_dpp v62, v23, v19 row_newbcast:1
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[162:163], v[122:123], v[62:63], v[162:163]
  v_pk_fma_f32 v[164:165], v[124:125], v[62:63], v[164:165]
  v_pk_fma_f32 v[170:171], v[130:131], v[62:63], v[170:171]
  v_pk_fma_f32 v[172:173], v[132:133], v[62:63], v[172:173]
  v_mul_f32_dpp v62, v23, v19 row_newbcast:2
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[178:179], v[138:139], v[62:63], v[178:179]
  v_pk_fma_f32 v[180:181], v[140:141], v[62:63], v[180:181]
  v_mul_f32_dpp v62, v23, v20 row_newbcast:0
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[150:151], v[110:111], v[62:63], v[150:151]
  v_pk_fma_f32 v[152:153], v[112:113], v[62:63], v[152:153]
  v_pk_fma_f32 v[158:159], v[118:119], v[62:63], v[158:159]
  v_pk_fma_f32 v[160:161], v[120:121], v[62:63], v[160:161]
  v_mul_f32_dpp v62, v23, v20 row_newbcast:1
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[166:167], v[126:127], v[62:63], v[166:167]
  v_pk_fma_f32 v[168:169], v[128:129], v[62:63], v[168:169]
  v_pk_fma_f32 v[174:175], v[134:135], v[62:63], v[174:175]
  v_pk_fma_f32 v[176:177], v[136:137], v[62:63], v[176:177]
  v_mul_f32_dpp v62, v23, v20 row_newbcast:2
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[182:183], v[142:143], v[62:63], v[182:183]
  v_pk_fma_f32 v[184:185], v[144:145], v[62:63], v[184:185]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[8:9], v[232:233], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[10:11], v[234:235], v[106:109]
  buffer_load_dwordx4 acc[88:91], v48, s[92:95], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[12:13], v[236:237], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[14:15], v[238:239], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[8:9], v[248:249], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[10:11], v[250:251], v[110:113]
  buffer_load_dwordx4 acc[92:95], v48, s[92:95], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[12:13], v[252:253], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[14:15], v[254:255], v[110:113]
  s_waitcnt vmcnt(26)
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[24:25], v[232:233], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[26:27], v[234:235], v[114:117]
  buffer_load_dwordx4 acc[104:107], v49, s[92:95], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[28:29], v[236:237], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[30:31], v[238:239], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[24:25], v[248:249], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[26:27], v[250:251], v[118:121]
  buffer_load_dwordx4 acc[108:111], v49, s[92:95], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[28:29], v[252:253], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[30:31], v[254:255], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[40:41], v[232:233], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[42:43], v[234:235], v[122:125]
  buffer_load_dwordx4 acc[120:123], v50, s[92:95], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[44:45], v[236:237], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[46:47], v[238:239], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[40:41], v[248:249], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[42:43], v[250:251], v[126:129]
  buffer_load_dwordx4 acc[124:127], v50, s[92:95], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[44:45], v[252:253], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[46:47], v[254:255], v[126:129]
  s_waitcnt vmcnt(26)
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[56:57], v[232:233], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[58:59], v[234:235], v[130:133]
  buffer_load_dwordx4 acc[136:139], v51, s[92:95], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[60:61], v[236:237], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[62:63], v[238:239], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[56:57], v[248:249], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[58:59], v[250:251], v[134:137]
  buffer_load_dwordx4 acc[140:143], v51, s[92:95], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[60:61], v[252:253], v[134:137]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[62:63], v[254:255], v[134:137]
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[72:73], v[232:233], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[74:75], v[234:235], v[138:141]
  buffer_load_dwordx4 acc[152:155], v52, s[92:95], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[76:77], v[236:237], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[78:79], v[238:239], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[72:73], v[248:249], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[74:75], v[250:251], v[142:145]
  buffer_load_dwordx4 acc[156:159], v52, s[92:95], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[76:77], v[252:253], v[142:145]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[78:79], v[254:255], v[142:145]
  v_mul_f32_dpp v62, v23, v21 row_newbcast:4
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[146:147], v[106:107], v[62:63], v[146:147]
  v_pk_fma_f32 v[148:149], v[108:109], v[62:63], v[148:149]
  v_pk_fma_f32 v[154:155], v[114:115], v[62:63], v[154:155]
  v_pk_fma_f32 v[156:157], v[116:117], v[62:63], v[156:157]
  v_mul_f32_dpp v62, v23, v21 row_newbcast:5
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[162:163], v[122:123], v[62:63], v[162:163]
  v_pk_fma_f32 v[164:165], v[124:125], v[62:63], v[164:165]
  v_pk_fma_f32 v[170:171], v[130:131], v[62:63], v[170:171]
  v_pk_fma_f32 v[172:173], v[132:133], v[62:63], v[172:173]
  v_mul_f32_dpp v62, v23, v21 row_newbcast:6
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[178:179], v[138:139], v[62:63], v[178:179]
  v_pk_fma_f32 v[180:181], v[140:141], v[62:63], v[180:181]
  v_mul_f32_dpp v62, v23, v22 row_newbcast:4
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[150:151], v[110:111], v[62:63], v[150:151]
  v_pk_fma_f32 v[152:153], v[112:113], v[62:63], v[152:153]
  v_pk_fma_f32 v[158:159], v[118:119], v[62:63], v[158:159]
  v_pk_fma_f32 v[160:161], v[120:121], v[62:63], v[160:161]
  v_mul_f32_dpp v62, v23, v22 row_newbcast:5
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[166:167], v[126:127], v[62:63], v[166:167]
  v_pk_fma_f32 v[168:169], v[128:129], v[62:63], v[168:169]
  v_pk_fma_f32 v[174:175], v[134:135], v[62:63], v[174:175]
  v_pk_fma_f32 v[176:177], v[136:137], v[62:63], v[176:177]
  v_mul_f32_dpp v62, v23, v22 row_newbcast:6
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[182:183], v[142:143], v[62:63], v[182:183]
  v_pk_fma_f32 v[184:185], v[144:145], v[62:63], v[184:185]
  s_add_u32 s60, 0x100, s80
  s_cmp_lt_u32 s60, s81
  s_cselect_b32 s4, s4, 0x0
  s_add_u32 s32, s32, s4
  s_addc_u32 s33, s33, 0x0
  s_waitcnt vmcnt(12)
  s_barrier
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[80:81], v[224:225], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[82:83], v[226:227], v[106:109]
  buffer_load_dwordx4 acc[0:3], v48, s[24:27], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[84:85], v[228:229], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[86:87], v[230:231], v[106:109]
  buffer_load_dword v23, v11, s[32:35], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[80:81], v[240:241], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[82:83], v[242:243], v[110:113]
  buffer_load_dwordx4 acc[4:7], v48, s[24:27], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[84:85], v[244:245], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[86:87], v[246:247], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[96:97], v[224:225], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[98:99], v[226:227], v[114:117]
  buffer_load_dwordx4 acc[16:19], v49, s[24:27], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[100:101], v[228:229], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[102:103], v[230:231], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[96:97], v[240:241], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[98:99], v[242:243], v[118:121]
  buffer_load_dwordx4 acc[20:23], v49, s[24:27], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[100:101], v[244:245], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[102:103], v[246:247], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[112:113], v[224:225], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[114:115], v[226:227], v[122:125]
  buffer_load_dwordx4 acc[32:35], v50, s[24:27], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[116:117], v[228:229], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[118:119], v[230:231], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[112:113], v[240:241], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[114:115], v[242:243], v[126:129]
  buffer_load_dwordx4 acc[36:39], v50, s[24:27], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[116:117], v[244:245], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[118:119], v[246:247], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[128:129], v[224:225], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[130:131], v[226:227], v[130:133]
  buffer_load_dwordx4 acc[48:51], v51, s[24:27], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[132:133], v[228:229], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[134:135], v[230:231], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[128:129], v[240:241], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[130:131], v[242:243], v[134:137]
  buffer_load_dwordx4 acc[52:55], v51, s[24:27], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[132:133], v[244:245], v[134:137]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[134:135], v[246:247], v[134:137]
  s_waitcnt vmcnt(17)
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[144:145], v[224:225], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[146:147], v[226:227], v[138:141]
  buffer_load_dwordx4 acc[64:67], v52, s[24:27], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[148:149], v[228:229], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[150:151], v[230:231], v[138:141]
  ds_read_b128 v[192:195], v2 offset:0
  ds_read_b32 v15, v3 offset:8320
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[144:145], v[240:241], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[146:147], v[242:243], v[142:145]
  buffer_load_dwordx4 acc[68:71], v52, s[24:27], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[148:149], v[244:245], v[142:145]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[150:151], v[246:247], v[142:145]
  ds_read_b128 v[196:199], v2 offset:64
  ds_read_b32 v16, v3 offset:8576
  v_mul_f32_dpp v62, v24, v19 row_newbcast:0
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[66:67], v[106:107], v[62:63], v[66:67]
  v_pk_fma_f32 v[68:69], v[108:109], v[62:63], v[68:69]
  v_pk_fma_f32 v[74:75], v[114:115], v[62:63], v[74:75]
  v_pk_fma_f32 v[76:77], v[116:117], v[62:63], v[76:77]
  v_mul_f32_dpp v62, v24, v19 row_newbcast:1
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[82:83], v[122:123], v[62:63], v[82:83]
  v_pk_fma_f32 v[84:85], v[124:125], v[62:63], v[84:85]
  v_pk_fma_f32 v[90:91], v[130:131], v[62:63], v[90:91]
  v_pk_fma_f32 v[92:93], v[132:133], v[62:63], v[92:93]
  v_mul_f32_dpp v62, v24, v19 row_newbcast:2
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[98:99], v[138:139], v[62:63], v[98:99]
  v_pk_fma_f32 v[100:101], v[140:141], v[62:63], v[100:101]
  v_mul_f32_dpp v62, v24, v20 row_newbcast:0
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[70:71], v[110:111], v[62:63], v[70:71]
  v_pk_fma_f32 v[72:73], v[112:113], v[62:63], v[72:73]
  v_pk_fma_f32 v[78:79], v[118:119], v[62:63], v[78:79]
  v_pk_fma_f32 v[80:81], v[120:121], v[62:63], v[80:81]
  v_mul_f32_dpp v62, v24, v20 row_newbcast:1
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[86:87], v[126:127], v[62:63], v[86:87]
  v_pk_fma_f32 v[88:89], v[128:129], v[62:63], v[88:89]
  v_pk_fma_f32 v[94:95], v[134:135], v[62:63], v[94:95]
  v_pk_fma_f32 v[96:97], v[136:137], v[62:63], v[96:97]
  v_mul_f32_dpp v62, v24, v20 row_newbcast:2
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[102:103], v[142:143], v[62:63], v[102:103]
  v_pk_fma_f32 v[104:105], v[144:145], v[62:63], v[104:105]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[88:89], v[232:233], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[90:91], v[234:235], v[106:109]
  buffer_load_dwordx4 acc[8:11], v48, s[24:27], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[92:93], v[236:237], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[94:95], v[238:239], v[106:109]
  ds_read_b128 v[200:203], v2 offset:128
  ds_read_b32 v17, v3 offset:8832
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[88:89], v[248:249], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[90:91], v[250:251], v[110:113]
  buffer_load_dwordx4 acc[12:15], v48, s[24:27], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[92:93], v[252:253], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[94:95], v[254:255], v[110:113]
  ds_read_b128 v[204:207], v2 offset:192
  ds_read_b32 v18, v3 offset:9088
  s_waitcnt vmcnt(17)
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[104:105], v[232:233], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[106:107], v[234:235], v[114:117]
  buffer_load_dwordx4 acc[24:27], v49, s[24:27], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[108:109], v[236:237], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[110:111], v[238:239], v[114:117]
  ds_read_b128 v[208:211], v2 offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[104:105], v[248:249], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[106:107], v[250:251], v[118:121]
  buffer_load_dwordx4 acc[28:31], v49, s[24:27], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[108:109], v[252:253], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[110:111], v[254:255], v[118:121]
  ds_read_b128 v[212:215], v2 offset:1088
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[120:121], v[232:233], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[122:123], v[234:235], v[122:125]
  buffer_load_dwordx4 acc[40:43], v50, s[24:27], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[124:125], v[236:237], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[126:127], v[238:239], v[122:125]
  ds_read_b128 v[216:219], v2 offset:1152
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[120:121], v[248:249], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[122:123], v[250:251], v[126:129]
  buffer_load_dwordx4 acc[44:47], v50, s[24:27], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[124:125], v[252:253], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[126:127], v[254:255], v[126:129]
  ds_read_b128 v[220:223], v2 offset:1216
  s_waitcnt vmcnt(17)
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[136:137], v[232:233], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[138:139], v[234:235], v[130:133]
  buffer_load_dwordx4 acc[56:59], v51, s[24:27], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[140:141], v[236:237], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[142:143], v[238:239], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[136:137], v[248:249], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[138:139], v[250:251], v[134:137]
  buffer_load_dwordx4 acc[60:63], v51, s[24:27], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[140:141], v[252:253], v[134:137]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[142:143], v[254:255], v[134:137]
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[152:153], v[232:233], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[154:155], v[234:235], v[138:141]
  buffer_load_dwordx4 acc[72:75], v52, s[24:27], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[156:157], v[236:237], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[158:159], v[238:239], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[152:153], v[248:249], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[154:155], v[250:251], v[142:145]
  buffer_load_dwordx4 acc[76:79], v52, s[24:27], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[156:157], v[252:253], v[142:145]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[158:159], v[254:255], v[142:145]
  v_mul_f32_dpp v62, v24, v21 row_newbcast:4
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[66:67], v[106:107], v[62:63], v[66:67]
  v_pk_fma_f32 v[68:69], v[108:109], v[62:63], v[68:69]
  v_pk_fma_f32 v[74:75], v[114:115], v[62:63], v[74:75]
  v_pk_fma_f32 v[76:77], v[116:117], v[62:63], v[76:77]
  v_mul_f32_dpp v62, v24, v21 row_newbcast:5
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[82:83], v[122:123], v[62:63], v[82:83]
  v_pk_fma_f32 v[84:85], v[124:125], v[62:63], v[84:85]
  v_pk_fma_f32 v[90:91], v[130:131], v[62:63], v[90:91]
  v_pk_fma_f32 v[92:93], v[132:133], v[62:63], v[92:93]
  v_mul_f32_dpp v62, v24, v21 row_newbcast:6
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[98:99], v[138:139], v[62:63], v[98:99]
  v_pk_fma_f32 v[100:101], v[140:141], v[62:63], v[100:101]
  v_mul_f32_dpp v62, v24, v22 row_newbcast:4
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[70:71], v[110:111], v[62:63], v[70:71]
  v_pk_fma_f32 v[72:73], v[112:113], v[62:63], v[72:73]
  v_pk_fma_f32 v[78:79], v[118:119], v[62:63], v[78:79]
  v_pk_fma_f32 v[80:81], v[120:121], v[62:63], v[80:81]
  v_mul_f32_dpp v62, v24, v22 row_newbcast:5
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[86:87], v[126:127], v[62:63], v[86:87]
  v_pk_fma_f32 v[88:89], v[128:129], v[62:63], v[88:89]
  v_pk_fma_f32 v[94:95], v[134:135], v[62:63], v[94:95]
  v_pk_fma_f32 v[96:97], v[136:137], v[62:63], v[96:97]
  v_mul_f32_dpp v62, v24, v22 row_newbcast:6
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[102:103], v[142:143], v[62:63], v[102:103]
  v_pk_fma_f32 v[104:105], v[144:145], v[62:63], v[104:105]
  s_add_u32 s60, 0x200, s80
  s_cmp_lt_u32 s60, s81
  s_cselect_b32 s57, s57, 0x0
  s_cselect_b32 s3, s3, 0x0
  s_add_u32 s60, 0x200, s80
  s_cmp_lt_u32 s60, s81
  s_cselect_b32 s58, s58, 0x0
  s_add_u32 s20, s20, s57
  s_addc_u32 s21, s21, 0x0
  s_add_u32 s28, s28, s3
  s_addc_u32 s29, s29, 0x0
  s_add_u32 s24, s24, s58
  s_addc_u32 s25, s25, 0x0
  s_add_u32 s92, s92, s90
  s_addc_u32 s93, s93, 0x0
  s_addk_i32 s80, 256
  s_cmp_lt_i32 s80, s81
  s_cbranch_scc0 label_actv_pi0
  s_branch label_gemm0_pi0
  label_actv_pi0:
  s_mov_b32 s36, 0xffffffff
  s_mov_b32 s37, 0xffffffff
  s_mov_b64 s[60:61], 0x0
  s_cmp_lt_u32 s82, s66
  s_cselect_b64 s[20:21], s[36:37], s[60:61]
  s_cmp_lt_u32 s83, s66
  s_cselect_b64 s[22:23], s[36:37], s[60:61]
  s_cmp_lt_u32 s84, s66
  s_cselect_b64 s[24:25], s[36:37], s[60:61]
  s_cmp_lt_u32 s85, s66
  s_cselect_b64 s[26:27], s[36:37], s[60:61]
  s_cmp_lt_u32 s86, s66
  s_cselect_b64 s[28:29], s[36:37], s[60:61]
  s_cmp_lt_u32 s87, s66
  s_cselect_b64 s[30:31], s[36:37], s[60:61]
  s_cmp_lt_u32 s88, s66
  s_cselect_b64 s[32:33], s[36:37], s[60:61]
  s_cmp_lt_u32 s89, s66
  s_cselect_b64 s[34:35], s[36:37], s[60:61]
  s_waitcnt vmcnt(16)
  buffer_load_dwordx4 acc[0:3], v53, s[12:15], 0x0 offen
  v_mul_f32_e64 v62, neg(v146), s6
  v_mul_f32_e64 v63, neg(v147), s6
  v_mul_f32_e64 v64, neg(v148), s6
  v_mul_f32_e64 v65, neg(v149), s6
  v_exp_f32 v62, v62
  v_exp_f32 v63, v63
  v_exp_f32 v64, v64
  v_exp_f32 v65, v65
  buffer_load_dwordx4 acc[4:7], v54, s[12:15], 0x0 offen
  v_add_f32_sdwa v62, v62, 1.0
  v_add_f32_sdwa v63, v63, 1.0
  v_add_f32_sdwa v64, v64, 1.0
  v_add_f32_sdwa v65, v65, 1.0
  v_rcp_f32 v62, v62
  v_rcp_f32 v63, v63
  v_rcp_f32 v64, v64
  v_rcp_f32 v65, v65
  v_mul_f32 v146, v146, v62
  v_mul_f32 v147, v147, v63
  v_mul_f32 v148, v148, v64
  v_mul_f32 v149, v149, v65
  v_mul_f32 v146, v146, v66
  v_mul_f32 v147, v147, v67
  v_mul_f32 v148, v148, v68
  v_mul_f32 v149, v149, v69
  buffer_load_dwordx4 acc[8:11], v55, s[12:15], 0x0 offen
  v_mul_f32_e64 v62, neg(v150), s6
  v_mul_f32_e64 v63, neg(v151), s6
  v_mul_f32_e64 v64, neg(v152), s6
  v_mul_f32_e64 v65, neg(v153), s6
  v_exp_f32 v62, v62
  v_exp_f32 v63, v63
  v_exp_f32 v64, v64
  v_exp_f32 v65, v65
  buffer_load_dwordx4 acc[12:15], v56, s[12:15], 0x0 offen
  s_add_u32 s12, s12, s78
  s_addc_u32 s13, s13, 0x0
  v_add_f32_sdwa v62, v62, 1.0
  v_add_f32_sdwa v63, v63, 1.0
  v_add_f32_sdwa v64, v64, 1.0
  v_add_f32_sdwa v65, v65, 1.0
  v_rcp_f32 v62, v62
  v_rcp_f32 v63, v63
  v_rcp_f32 v64, v64
  v_rcp_f32 v65, v65
  v_mul_f32 v150, v150, v62
  v_mul_f32 v151, v151, v63
  v_mul_f32 v152, v152, v64
  v_mul_f32 v153, v153, v65
  v_mul_f32 v150, v150, v70
  v_mul_f32 v151, v151, v71
  v_mul_f32 v152, v152, v72
  v_mul_f32 v153, v153, v73
  s_waitcnt vmcnt(16)
  buffer_load_dwordx4 acc[16:19], v53, s[12:15], 0x0 offen
  v_mul_f32_e64 v62, neg(v154), s6
  v_mul_f32_e64 v63, neg(v155), s6
  v_mul_f32_e64 v64, neg(v156), s6
  v_mul_f32_e64 v65, neg(v157), s6
  v_exp_f32 v62, v62
  v_exp_f32 v63, v63
  v_exp_f32 v64, v64
  v_exp_f32 v65, v65
  buffer_load_dwordx4 acc[20:23], v54, s[12:15], 0x0 offen
  v_add_f32_sdwa v62, v62, 1.0
  v_add_f32_sdwa v63, v63, 1.0
  v_add_f32_sdwa v64, v64, 1.0
  v_add_f32_sdwa v65, v65, 1.0
  v_rcp_f32 v62, v62
  v_rcp_f32 v63, v63
  v_rcp_f32 v64, v64
  v_rcp_f32 v65, v65
  v_mul_f32 v154, v154, v62
  v_mul_f32 v155, v155, v63
  v_mul_f32 v156, v156, v64
  v_mul_f32 v157, v157, v65
  v_mul_f32 v154, v154, v74
  v_mul_f32 v155, v155, v75
  v_mul_f32 v156, v156, v76
  v_mul_f32 v157, v157, v77
  buffer_load_dwordx4 acc[24:27], v55, s[12:15], 0x0 offen
  v_mul_f32_e64 v62, neg(v158), s6
  v_mul_f32_e64 v63, neg(v159), s6
  v_mul_f32_e64 v64, neg(v160), s6
  v_mul_f32_e64 v65, neg(v161), s6
  v_exp_f32 v62, v62
  v_exp_f32 v63, v63
  v_exp_f32 v64, v64
  v_exp_f32 v65, v65
  buffer_load_dwordx4 acc[28:31], v56, s[12:15], 0x0 offen
  s_add_u32 s12, s12, s78
  s_addc_u32 s13, s13, 0x0
  v_add_f32_sdwa v62, v62, 1.0
  v_add_f32_sdwa v63, v63, 1.0
  v_add_f32_sdwa v64, v64, 1.0
  v_add_f32_sdwa v65, v65, 1.0
  v_rcp_f32 v62, v62
  v_rcp_f32 v63, v63
  v_rcp_f32 v64, v64
  v_rcp_f32 v65, v65
  v_mul_f32 v158, v158, v62
  v_mul_f32 v159, v159, v63
  v_mul_f32 v160, v160, v64
  v_mul_f32 v161, v161, v65
  v_mul_f32 v158, v158, v78
  v_mul_f32 v159, v159, v79
  v_mul_f32 v160, v160, v80
  v_mul_f32 v161, v161, v81
  s_waitcnt vmcnt(16)
  buffer_load_dwordx4 acc[32:35], v53, s[12:15], 0x0 offen
  v_mul_f32_e64 v62, neg(v162), s6
  v_mul_f32_e64 v63, neg(v163), s6
  v_mul_f32_e64 v64, neg(v164), s6
  v_mul_f32_e64 v65, neg(v165), s6
  v_exp_f32 v62, v62
  v_exp_f32 v63, v63
  v_exp_f32 v64, v64
  v_exp_f32 v65, v65
  buffer_load_dwordx4 acc[36:39], v54, s[12:15], 0x0 offen
  v_add_f32_sdwa v62, v62, 1.0
  v_add_f32_sdwa v63, v63, 1.0
  v_add_f32_sdwa v64, v64, 1.0
  v_add_f32_sdwa v65, v65, 1.0
  v_rcp_f32 v62, v62
  v_rcp_f32 v63, v63
  v_rcp_f32 v64, v64
  v_rcp_f32 v65, v65
  v_mul_f32 v162, v162, v62
  v_mul_f32 v163, v163, v63
  v_mul_f32 v164, v164, v64
  v_mul_f32 v165, v165, v65
  v_mul_f32 v162, v162, v82
  v_mul_f32 v163, v163, v83
  v_mul_f32 v164, v164, v84
  v_mul_f32 v165, v165, v85
  buffer_load_dwordx4 acc[40:43], v55, s[12:15], 0x0 offen
  v_mul_f32_e64 v62, neg(v166), s6
  v_mul_f32_e64 v63, neg(v167), s6
  v_mul_f32_e64 v64, neg(v168), s6
  v_mul_f32_e64 v65, neg(v169), s6
  v_exp_f32 v62, v62
  v_exp_f32 v63, v63
  v_exp_f32 v64, v64
  v_exp_f32 v65, v65
  buffer_load_dwordx4 acc[44:47], v56, s[12:15], 0x0 offen
  s_add_u32 s12, s12, s78
  s_addc_u32 s13, s13, 0x0
  v_add_f32_sdwa v62, v62, 1.0
  v_add_f32_sdwa v63, v63, 1.0
  v_add_f32_sdwa v64, v64, 1.0
  v_add_f32_sdwa v65, v65, 1.0
  v_rcp_f32 v62, v62
  v_rcp_f32 v63, v63
  v_rcp_f32 v64, v64
  v_rcp_f32 v65, v65
  v_mul_f32 v166, v166, v62
  v_mul_f32 v167, v167, v63
  v_mul_f32 v168, v168, v64
  v_mul_f32 v169, v169, v65
  v_mul_f32 v166, v166, v86
  v_mul_f32 v167, v167, v87
  v_mul_f32 v168, v168, v88
  v_mul_f32 v169, v169, v89
  s_waitcnt vmcnt(16)
  buffer_load_dwordx4 acc[48:51], v53, s[12:15], 0x0 offen
  v_mul_f32_e64 v62, neg(v170), s6
  v_mul_f32_e64 v63, neg(v171), s6
  v_mul_f32_e64 v64, neg(v172), s6
  v_mul_f32_e64 v65, neg(v173), s6
  v_exp_f32 v62, v62
  v_exp_f32 v63, v63
  v_exp_f32 v64, v64
  v_exp_f32 v65, v65
  buffer_load_dwordx4 acc[52:55], v54, s[12:15], 0x0 offen
  v_add_f32_sdwa v62, v62, 1.0
  v_add_f32_sdwa v63, v63, 1.0
  v_add_f32_sdwa v64, v64, 1.0
  v_add_f32_sdwa v65, v65, 1.0
  v_rcp_f32 v62, v62
  v_rcp_f32 v63, v63
  v_rcp_f32 v64, v64
  v_rcp_f32 v65, v65
  v_mul_f32 v170, v170, v62
  v_mul_f32 v171, v171, v63
  v_mul_f32 v172, v172, v64
  v_mul_f32 v173, v173, v65
  v_mul_f32 v170, v170, v90
  v_mul_f32 v171, v171, v91
  v_mul_f32 v172, v172, v92
  v_mul_f32 v173, v173, v93
  buffer_load_dwordx4 acc[56:59], v55, s[12:15], 0x0 offen
  v_mul_f32_e64 v62, neg(v174), s6
  v_mul_f32_e64 v63, neg(v175), s6
  v_mul_f32_e64 v64, neg(v176), s6
  v_mul_f32_e64 v65, neg(v177), s6
  v_exp_f32 v62, v62
  v_exp_f32 v63, v63
  v_exp_f32 v64, v64
  v_exp_f32 v65, v65
  buffer_load_dwordx4 acc[60:63], v56, s[12:15], 0x0 offen
  s_add_u32 s12, s12, s78
  s_addc_u32 s13, s13, 0x0
  v_add_f32_sdwa v62, v62, 1.0
  v_add_f32_sdwa v63, v63, 1.0
  v_add_f32_sdwa v64, v64, 1.0
  v_add_f32_sdwa v65, v65, 1.0
  v_rcp_f32 v62, v62
  v_rcp_f32 v63, v63
  v_rcp_f32 v64, v64
  v_rcp_f32 v65, v65
  v_mul_f32 v174, v174, v62
  v_mul_f32 v175, v175, v63
  v_mul_f32 v176, v176, v64
  v_mul_f32 v177, v177, v65
  v_mul_f32 v174, v174, v94
  v_mul_f32 v175, v175, v95
  v_mul_f32 v176, v176, v96
  v_mul_f32 v177, v177, v97
  s_waitcnt vmcnt(16)
  buffer_load_dwordx4 acc[64:67], v53, s[12:15], 0x0 offen
  v_mul_f32_e64 v62, neg(v178), s6
  v_mul_f32_e64 v63, neg(v179), s6
  v_mul_f32_e64 v64, neg(v180), s6
  v_mul_f32_e64 v65, neg(v181), s6
  v_exp_f32 v62, v62
  v_exp_f32 v63, v63
  v_exp_f32 v64, v64
  v_exp_f32 v65, v65
  buffer_load_dwordx4 acc[68:71], v54, s[12:15], 0x0 offen
  v_add_f32_sdwa v62, v62, 1.0
  v_add_f32_sdwa v63, v63, 1.0
  v_add_f32_sdwa v64, v64, 1.0
  v_add_f32_sdwa v65, v65, 1.0
  v_rcp_f32 v62, v62
  v_rcp_f32 v63, v63
  v_rcp_f32 v64, v64
  v_rcp_f32 v65, v65
  v_mul_f32 v178, v178, v62
  v_mul_f32 v179, v179, v63
  v_mul_f32 v180, v180, v64
  v_mul_f32 v181, v181, v65
  v_mul_f32 v178, v178, v98
  v_mul_f32 v179, v179, v99
  v_mul_f32 v180, v180, v100
  v_mul_f32 v181, v181, v101
  buffer_load_dwordx4 acc[72:75], v55, s[12:15], 0x0 offen
  v_mul_f32_e64 v62, neg(v182), s6
  v_mul_f32_e64 v63, neg(v183), s6
  v_mul_f32_e64 v64, neg(v184), s6
  v_mul_f32_e64 v65, neg(v185), s6
  v_exp_f32 v62, v62
  v_exp_f32 v63, v63
  v_exp_f32 v64, v64
  v_exp_f32 v65, v65
  buffer_load_dwordx4 acc[76:79], v56, s[12:15], 0x0 offen
  v_add_f32_sdwa v62, v62, 1.0
  v_add_f32_sdwa v63, v63, 1.0
  v_add_f32_sdwa v64, v64, 1.0
  v_add_f32_sdwa v65, v65, 1.0
  v_rcp_f32 v62, v62
  v_rcp_f32 v63, v63
  v_rcp_f32 v64, v64
  v_rcp_f32 v65, v65
  v_mul_f32 v182, v182, v62
  v_mul_f32 v183, v183, v63
  v_mul_f32 v184, v184, v64
  v_mul_f32 v185, v185, v65
  v_mul_f32 v182, v182, v102
  v_mul_f32 v183, v183, v103
  v_mul_f32 v184, v184, v104
  v_mul_f32 v185, v185, v105
  v_lshlrev_b32 v62, 0x2, v0
  s_mul_i32 s60, s82, s71
  v_add_u32_e64 v82, v62, s60
  v_mov_b32 v83, 0x0
  s_mul_i32 s60, s83, s71
  v_add_u32_e64 v84, v62, s60
  v_mov_b32 v85, 0x0
  s_mul_i32 s60, s84, s71
  v_add_u32_e64 v86, v62, s60
  v_mov_b32 v87, 0x0
  s_mul_i32 s60, s85, s71
  v_add_u32_e64 v88, v62, s60
  v_mov_b32 v89, 0x0
  s_mul_i32 s60, s86, s71
  v_add_u32_e64 v90, v62, s60
  v_mov_b32 v91, 0x0
  s_mul_i32 s60, s87, s71
  v_add_u32_e64 v92, v62, s60
  v_mov_b32 v93, 0x0
  s_mul_i32 s60, s88, s71
  v_add_u32_e64 v94, v62, s60
  v_mov_b32 v95, 0x0
  s_mul_i32 s60, s89, s71
  v_add_u32_e64 v96, v62, s60
  v_mov_b32 v97, 0x0
  buffer_load_dword v23, v6, s[16:19], 0x0 offen
  v_mov_b32 v28, 0x358637bd
  v_mov_b32 v29, 0x358637bd
  v_max3_f32 v28, abs(v146), abs(v147), v28
  v_max3_f32 v28, abs(v148), abs(v149), v28
  v_max3_f32 v29, abs(v150), abs(v151), v29
  v_max3_f32 v29, abs(v152), abs(v153), v29
  v_max3_f32 v28, abs(v154), abs(v155), v28
  v_max3_f32 v28, abs(v156), abs(v157), v28
  v_max3_f32 v29, abs(v158), abs(v159), v29
  v_max3_f32 v29, abs(v160), abs(v161), v29
  v_lshlrev_b32 v62, 0x3, v0
  s_mul_i32 s60, 0x200, s7
  v_add_u32 v62, s60, v62
  ds_write_b64 v62, v[28:29] offset:18688
  s_waitcnt lgkmcnt(0)
  s_barrier
  v_and_b32 v62, 0xf, v0
  v_lshlrev_b32 v62, 0x3, v62
  ds_read_b64 v[98:99], v62 offset:18688
  ds_read_b64 v[100:101], v62 offset:18816
  ds_read_b64 v[102:103], v62 offset:18944
  ds_read_b64 v[104:105], v62 offset:19072
  ds_read_b64 v[106:107], v62 offset:19200
  ds_read_b64 v[108:109], v62 offset:19328
  ds_read_b64 v[110:111], v62 offset:19456
  ds_read_b64 v[112:113], v62 offset:19584
  ds_read_b64 v[114:115], v62 offset:19712
  ds_read_b64 v[116:117], v62 offset:19840
  ds_read_b64 v[118:119], v62 offset:19968
  ds_read_b64 v[120:121], v62 offset:20096
  ds_read_b64 v[122:123], v62 offset:20224
  ds_read_b64 v[124:125], v62 offset:20352
  ds_read_b64 v[126:127], v62 offset:20480
  ds_read_b64 v[128:129], v62 offset:20608
  s_waitcnt lgkmcnt(0)
  v_max3_f32 v28, abs(v98), abs(v100), v28
  v_max3_f32 v29, abs(v99), abs(v101), v29
  v_max3_f32 v28, abs(v102), abs(v104), v28
  v_max3_f32 v29, abs(v103), abs(v105), v29
  v_max3_f32 v28, abs(v106), abs(v108), v28
  v_max3_f32 v29, abs(v107), abs(v109), v29
  v_max3_f32 v28, abs(v110), abs(v112), v28
  v_max3_f32 v29, abs(v111), abs(v113), v29
  v_max3_f32 v28, abs(v114), abs(v116), v28
  v_max3_f32 v29, abs(v115), abs(v117), v29
  v_max3_f32 v28, abs(v118), abs(v120), v28
  v_max3_f32 v29, abs(v119), abs(v121), v29
  v_max3_f32 v28, abs(v122), abs(v124), v28
  v_max3_f32 v29, abs(v123), abs(v125), v29
  v_max3_f32 v28, abs(v126), abs(v128), v28
  v_max3_f32 v29, abs(v127), abs(v129), v29
  v_rcp_f32 v28, v28
  v_rcp_f32 v29, v29
  v_mov_b32 v62, 0x43700000
  v_mul_f32 v28, v62, v28
  v_mul_f32 v29, v62, v29
  v_mul_f32 v146, v28, v146
  v_mul_f32 v147, v28, v147
  v_mul_f32 v148, v28, v148
  v_mul_f32 v149, v28, v149
  v_cvt_pk_fp8_f32 v146, v146, v147 op_sel:[0, 0, 0]
  v_cvt_pk_fp8_f32 v146, v148, v149 op_sel:[0, 0, 1]
  v_mul_f32 v150, v29, v150
  v_mul_f32 v151, v29, v151
  v_mul_f32 v152, v29, v152
  v_mul_f32 v153, v29, v153
  v_cvt_pk_fp8_f32 v147, v150, v151 op_sel:[0, 0, 0]
  v_cvt_pk_fp8_f32 v147, v152, v153 op_sel:[0, 0, 1]
  v_mul_f32 v154, v28, v154
  v_mul_f32 v155, v28, v155
  v_mul_f32 v156, v28, v156
  v_mul_f32 v157, v28, v157
  v_cvt_pk_fp8_f32 v148, v154, v155 op_sel:[0, 0, 0]
  v_cvt_pk_fp8_f32 v148, v156, v157 op_sel:[0, 0, 1]
  v_mul_f32 v158, v29, v158
  v_mul_f32 v159, v29, v159
  v_mul_f32 v160, v29, v160
  v_mul_f32 v161, v29, v161
  v_cvt_pk_fp8_f32 v149, v158, v159 op_sel:[0, 0, 0]
  v_cvt_pk_fp8_f32 v149, v160, v161 op_sel:[0, 0, 1]
  v_rcp_f32 v34, v28
  v_rcp_f32 v35, v29
  v_mov_b32 v30, 0x358637bd
  v_mov_b32 v31, 0x358637bd
  v_max3_f32 v30, abs(v162), abs(v163), v30
  v_max3_f32 v30, abs(v164), abs(v165), v30
  v_max3_f32 v31, abs(v166), abs(v167), v31
  v_max3_f32 v31, abs(v168), abs(v169), v31
  v_max3_f32 v30, abs(v170), abs(v171), v30
  v_max3_f32 v30, abs(v172), abs(v173), v30
  v_max3_f32 v31, abs(v174), abs(v175), v31
  v_max3_f32 v31, abs(v176), abs(v177), v31
  v_lshlrev_b32 v62, 0x3, v0
  s_mul_i32 s60, 0x200, s7
  v_add_u32 v62, s60, v62
  ds_write_b64 v62, v[30:31] offset:18688
  s_waitcnt lgkmcnt(0)
  s_barrier
  v_and_b32 v62, 0xf, v0
  v_lshlrev_b32 v62, 0x3, v62
  ds_read_b64 v[98:99], v62 offset:18688
  ds_read_b64 v[100:101], v62 offset:18816
  ds_read_b64 v[102:103], v62 offset:18944
  ds_read_b64 v[104:105], v62 offset:19072
  ds_read_b64 v[106:107], v62 offset:19200
  ds_read_b64 v[108:109], v62 offset:19328
  ds_read_b64 v[110:111], v62 offset:19456
  ds_read_b64 v[112:113], v62 offset:19584
  ds_read_b64 v[114:115], v62 offset:19712
  ds_read_b64 v[116:117], v62 offset:19840
  ds_read_b64 v[118:119], v62 offset:19968
  ds_read_b64 v[120:121], v62 offset:20096
  ds_read_b64 v[122:123], v62 offset:20224
  ds_read_b64 v[124:125], v62 offset:20352
  ds_read_b64 v[126:127], v62 offset:20480
  ds_read_b64 v[128:129], v62 offset:20608
  s_waitcnt lgkmcnt(0)
  v_max3_f32 v30, abs(v98), abs(v100), v30
  v_max3_f32 v31, abs(v99), abs(v101), v31
  v_max3_f32 v30, abs(v102), abs(v104), v30
  v_max3_f32 v31, abs(v103), abs(v105), v31
  v_max3_f32 v30, abs(v106), abs(v108), v30
  v_max3_f32 v31, abs(v107), abs(v109), v31
  v_max3_f32 v30, abs(v110), abs(v112), v30
  v_max3_f32 v31, abs(v111), abs(v113), v31
  v_max3_f32 v30, abs(v114), abs(v116), v30
  v_max3_f32 v31, abs(v115), abs(v117), v31
  v_max3_f32 v30, abs(v118), abs(v120), v30
  v_max3_f32 v31, abs(v119), abs(v121), v31
  v_max3_f32 v30, abs(v122), abs(v124), v30
  v_max3_f32 v31, abs(v123), abs(v125), v31
  v_max3_f32 v30, abs(v126), abs(v128), v30
  v_max3_f32 v31, abs(v127), abs(v129), v31
  v_rcp_f32 v30, v30
  v_rcp_f32 v31, v31
  v_mov_b32 v62, 0x43700000
  v_mul_f32 v30, v62, v30
  v_mul_f32 v31, v62, v31
  v_mul_f32 v162, v30, v162
  v_mul_f32 v163, v30, v163
  v_mul_f32 v164, v30, v164
  v_mul_f32 v165, v30, v165
  v_cvt_pk_fp8_f32 v150, v162, v163 op_sel:[0, 0, 0]
  v_cvt_pk_fp8_f32 v150, v164, v165 op_sel:[0, 0, 1]
  v_mul_f32 v166, v31, v166
  v_mul_f32 v167, v31, v167
  v_mul_f32 v168, v31, v168
  v_mul_f32 v169, v31, v169
  v_cvt_pk_fp8_f32 v151, v166, v167 op_sel:[0, 0, 0]
  v_cvt_pk_fp8_f32 v151, v168, v169 op_sel:[0, 0, 1]
  v_mul_f32 v170, v30, v170
  v_mul_f32 v171, v30, v171
  v_mul_f32 v172, v30, v172
  v_mul_f32 v173, v30, v173
  v_cvt_pk_fp8_f32 v152, v170, v171 op_sel:[0, 0, 0]
  v_cvt_pk_fp8_f32 v152, v172, v173 op_sel:[0, 0, 1]
  v_mul_f32 v174, v31, v174
  v_mul_f32 v175, v31, v175
  v_mul_f32 v176, v31, v176
  v_mul_f32 v177, v31, v177
  v_cvt_pk_fp8_f32 v153, v174, v175 op_sel:[0, 0, 0]
  v_cvt_pk_fp8_f32 v153, v176, v177 op_sel:[0, 0, 1]
  v_rcp_f32 v36, v30
  v_rcp_f32 v37, v31
  v_mov_b32 v32, 0x358637bd
  v_mov_b32 v33, 0x358637bd
  v_max3_f32 v32, abs(v178), abs(v179), v32
  v_max3_f32 v32, abs(v180), abs(v181), v32
  v_max3_f32 v33, abs(v182), abs(v183), v33
  v_max3_f32 v33, abs(v184), abs(v185), v33
  v_lshlrev_b32 v62, 0x3, v0
  s_mul_i32 s60, 0x200, s7
  v_add_u32 v62, s60, v62
  ds_write_b64 v62, v[32:33] offset:18688
  s_waitcnt lgkmcnt(0)
  s_barrier
  v_and_b32 v62, 0xf, v0
  v_lshlrev_b32 v62, 0x3, v62
  ds_read_b64 v[98:99], v62 offset:18688
  ds_read_b64 v[100:101], v62 offset:18816
  ds_read_b64 v[102:103], v62 offset:18944
  ds_read_b64 v[104:105], v62 offset:19072
  ds_read_b64 v[106:107], v62 offset:19200
  ds_read_b64 v[108:109], v62 offset:19328
  ds_read_b64 v[110:111], v62 offset:19456
  ds_read_b64 v[112:113], v62 offset:19584
  ds_read_b64 v[114:115], v62 offset:19712
  ds_read_b64 v[116:117], v62 offset:19840
  ds_read_b64 v[118:119], v62 offset:19968
  ds_read_b64 v[120:121], v62 offset:20096
  ds_read_b64 v[122:123], v62 offset:20224
  ds_read_b64 v[124:125], v62 offset:20352
  ds_read_b64 v[126:127], v62 offset:20480
  ds_read_b64 v[128:129], v62 offset:20608
  s_waitcnt lgkmcnt(0)
  v_max3_f32 v32, abs(v98), abs(v100), v32
  v_max3_f32 v33, abs(v99), abs(v101), v33
  v_max3_f32 v32, abs(v102), abs(v104), v32
  v_max3_f32 v33, abs(v103), abs(v105), v33
  v_max3_f32 v32, abs(v106), abs(v108), v32
  v_max3_f32 v33, abs(v107), abs(v109), v33
  v_max3_f32 v32, abs(v110), abs(v112), v32
  v_max3_f32 v33, abs(v111), abs(v113), v33
  v_max3_f32 v32, abs(v114), abs(v116), v32
  v_max3_f32 v33, abs(v115), abs(v117), v33
  v_max3_f32 v32, abs(v118), abs(v120), v32
  v_max3_f32 v33, abs(v119), abs(v121), v33
  v_max3_f32 v32, abs(v122), abs(v124), v32
  v_max3_f32 v33, abs(v123), abs(v125), v33
  v_max3_f32 v32, abs(v126), abs(v128), v32
  v_max3_f32 v33, abs(v127), abs(v129), v33
  v_rcp_f32 v32, v32
  v_rcp_f32 v33, v33
  v_mov_b32 v62, 0x43700000
  v_mul_f32 v32, v62, v32
  v_mul_f32 v33, v62, v33
  v_mul_f32 v178, v32, v178
  v_mul_f32 v179, v32, v179
  v_mul_f32 v180, v32, v180
  v_mul_f32 v181, v32, v181
  v_cvt_pk_fp8_f32 v154, v178, v179 op_sel:[0, 0, 0]
  v_cvt_pk_fp8_f32 v154, v180, v181 op_sel:[0, 0, 1]
  v_mul_f32 v182, v33, v182
  v_mul_f32 v183, v33, v183
  v_mul_f32 v184, v33, v184
  v_mul_f32 v185, v33, v185
  v_cvt_pk_fp8_f32 v155, v182, v183 op_sel:[0, 0, 0]
  v_cvt_pk_fp8_f32 v155, v184, v185 op_sel:[0, 0, 1]
  v_rcp_f32 v38, v32
  v_rcp_f32 v39, v33
  v_lshrrev_b32 v62, 0x5, v0
  v_lshlrev_b32 v63, 0x5, v62
  v_and_b32 v62, 0x1f, v0
  v_lshrrev_b32 v64, 0x4, v62
  v_add_u32 v63, v64, v63
  v_and_b32 v62, 0xf, v0
  v_lshlrev_b32 v62, 0x1, v62
  v_add_u32 v63, v62, v63
  v_lshlrev_b32 v62, 0x2, v63
  s_mul_i32 s60, 0x100, s7
  v_add_u32_e64 v62, v62, s60
  ds_write_b32 v62, v146 offset:20736
  ds_write_b32 v62, v147 offset:25856
  ds_write_b32 v62, v148 offset:21760
  ds_write_b32 v62, v149 offset:26880
  ds_write_b32 v62, v150 offset:22784
  ds_write_b32 v62, v151 offset:27904
  ds_write_b32 v62, v152 offset:23808
  ds_write_b32 v62, v153 offset:28928
  ds_write_b32 v62, v154 offset:24832
  ds_write_b32 v62, v155 offset:29952
  s_waitcnt lgkmcnt(0)
  s_barrier
  v_lshrrev_b32 v62, 0x4, v0
  v_lshlrev_b32 v63, 0x6, v62
  v_and_b32 v62, 0xf, v0
  v_lshlrev_b32 v62, 0x1, v62
  v_add_u32 v63, v62, v63
  v_lshlrev_b32 v62, 0x2, v63
  ds_read_b64 v[146:147], v62 offset:20736
  ds_read_b64 v[148:149], v62 offset:20864
  ds_read_b64 v[150:151], v62 offset:21760
  ds_read_b64 v[152:153], v62 offset:21888
  ds_read_b64 v[154:155], v62 offset:22784
  ds_read_b64 v[156:157], v62 offset:22912
  ds_read_b64 v[158:159], v62 offset:23808
  ds_read_b64 v[160:161], v62 offset:23936
  ds_read_b64 v[162:163], v62 offset:24832
  ds_read_b64 v[164:165], v62 offset:24960
  ds_read_b64 v[166:167], v62 offset:25856
  ds_read_b64 v[168:169], v62 offset:25984
  ds_read_b64 v[170:171], v62 offset:26880
  ds_read_b64 v[172:173], v62 offset:27008
  ds_read_b64 v[174:175], v62 offset:27904
  ds_read_b64 v[176:177], v62 offset:28032
  ds_read_b64 v[178:179], v62 offset:28928
  ds_read_b64 v[180:181], v62 offset:29056
  ds_read_b64 v[182:183], v62 offset:29952
  ds_read_b64 v[184:185], v62 offset:30080
  s_add_u32 s12, s12, s56
  s_addc_u32 s13, s13, 0x0
  s_add_u32 s16, s16, s79
  s_addc_u32 s17, s17, 0x0
  s_waitcnt lgkmcnt(0)
  s_barrier
  v_mov_b32 v192, 0x0
  v_mov_b32 v224, 0x0
  v_mov_b32 v193, 0x0
  v_mov_b32 v225, 0x0
  v_mov_b32 v194, 0x0
  v_mov_b32 v226, 0x0
  v_mov_b32 v195, 0x0
  v_mov_b32 v227, 0x0
  v_mov_b32 v196, 0x0
  v_mov_b32 v228, 0x0
  v_mov_b32 v197, 0x0
  v_mov_b32 v229, 0x0
  v_mov_b32 v198, 0x0
  v_mov_b32 v230, 0x0
  v_mov_b32 v199, 0x0
  v_mov_b32 v231, 0x0
  v_mov_b32 v200, 0x0
  v_mov_b32 v232, 0x0
  v_mov_b32 v201, 0x0
  v_mov_b32 v233, 0x0
  v_mov_b32 v202, 0x0
  v_mov_b32 v234, 0x0
  v_mov_b32 v203, 0x0
  v_mov_b32 v235, 0x0
  v_mov_b32 v204, 0x0
  v_mov_b32 v236, 0x0
  v_mov_b32 v205, 0x0
  v_mov_b32 v237, 0x0
  v_mov_b32 v206, 0x0
  v_mov_b32 v238, 0x0
  v_mov_b32 v207, 0x0
  v_mov_b32 v239, 0x0
  ds_write_b64 v4, v[192:193] offset:20736
  ds_write_b64 v4, v[194:195] offset:29440
  ds_write_b64 v4, v[196:197] offset:22912
  ds_write_b64 v4, v[198:199] offset:31616
  ds_write_b64 v4, v[200:201] offset:25088
  ds_write_b64 v4, v[202:203] offset:33792
  ds_write_b64 v4, v[204:205] offset:27264
  ds_write_b64 v4, v[206:207] offset:35968
  s_mov_b32 s80, 0x0
  s_waitcnt vmcnt(0) & expcnt(0) & lgkmcnt(0)
  label_gemm2_pi0:
  s_waitcnt vmcnt(32) & lgkmcnt(0)
  s_barrier
  v_mfma_f32_16x16x32_fp8_fp8 v[192:195], acc[0:1], v[146:147], 0x0
  ds_read_b32 v66, v5 offset:20736
  ds_read_b32 v67, v5 offset:25088
  v_mfma_f32_16x16x32_fp8_fp8 v[192:195], acc[2:3], v[148:149], v[192:195]
  buffer_load_dwordx4 acc[80:83], v53, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[196:199], acc[0:1], v[166:167], 0x0
  ds_read_b32 v68, v5 offset:20768
  ds_read_b32 v69, v5 offset:25120
  v_mfma_f32_16x16x32_fp8_fp8 v[196:199], acc[2:3], v[168:169], v[196:199]
  buffer_load_dword v24, v6, s[16:19], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[200:203], acc[4:5], v[146:147], 0x0
  ds_read_b32 v70, v5 offset:20800
  ds_read_b32 v71, v5 offset:25152
  v_mfma_f32_16x16x32_fp8_fp8 v[200:203], acc[6:7], v[148:149], v[200:203]
  buffer_load_dwordx4 acc[84:87], v54, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[204:207], acc[4:5], v[166:167], 0x0
  ds_read_b32 v72, v5 offset:20832
  ds_read_b32 v73, v5 offset:25184
  v_mfma_f32_16x16x32_fp8_fp8 v[204:207], acc[6:7], v[168:169], v[204:207]
  v_mfma_f32_16x16x32_fp8_fp8 v[208:211], acc[8:9], v[146:147], 0x0
  ds_read_b32 v74, v5 offset:29440
  ds_read_b32 v75, v5 offset:33792
  v_mfma_f32_16x16x32_fp8_fp8 v[208:211], acc[10:11], v[148:149], v[208:211]
  buffer_load_dwordx4 acc[88:91], v55, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[212:215], acc[8:9], v[166:167], 0x0
  ds_read_b32 v76, v5 offset:29472
  ds_read_b32 v77, v5 offset:33824
  v_mfma_f32_16x16x32_fp8_fp8 v[212:215], acc[10:11], v[168:169], v[212:215]
  v_mfma_f32_16x16x32_fp8_fp8 v[216:219], acc[12:13], v[146:147], 0x0
  ds_read_b32 v78, v5 offset:29504
  ds_read_b32 v79, v5 offset:33856
  v_mfma_f32_16x16x32_fp8_fp8 v[216:219], acc[14:15], v[148:149], v[216:219]
  buffer_load_dwordx4 acc[92:95], v56, s[12:15], 0x0 offen
  s_add_u32 s12, s12, s78
  s_addc_u32 s13, s13, 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[220:223], acc[12:13], v[166:167], 0x0
  ds_read_b32 v80, v5 offset:29536
  ds_read_b32 v81, v5 offset:33888
  v_mfma_f32_16x16x32_fp8_fp8 v[220:223], acc[14:15], v[168:169], v[220:223]
  s_waitcnt vmcnt(33)
  v_mfma_f32_16x16x32_fp8_fp8 v[192:195], acc[16:17], v[150:151], v[192:195]
  v_mfma_f32_16x16x32_fp8_fp8 v[192:195], acc[18:19], v[152:153], v[192:195]
  buffer_load_dwordx4 acc[96:99], v53, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[196:199], acc[16:17], v[170:171], v[196:199]
  v_mfma_f32_16x16x32_fp8_fp8 v[196:199], acc[18:19], v[172:173], v[196:199]
  v_mfma_f32_16x16x32_fp8_fp8 v[200:203], acc[20:21], v[150:151], v[200:203]
  v_mfma_f32_16x16x32_fp8_fp8 v[200:203], acc[22:23], v[152:153], v[200:203]
  buffer_load_dwordx4 acc[100:103], v54, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[204:207], acc[20:21], v[170:171], v[204:207]
  v_mfma_f32_16x16x32_fp8_fp8 v[204:207], acc[22:23], v[172:173], v[204:207]
  v_mfma_f32_16x16x32_fp8_fp8 v[208:211], acc[24:25], v[150:151], v[208:211]
  v_mfma_f32_16x16x32_fp8_fp8 v[208:211], acc[26:27], v[152:153], v[208:211]
  buffer_load_dwordx4 acc[104:107], v55, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[212:215], acc[24:25], v[170:171], v[212:215]
  v_mfma_f32_16x16x32_fp8_fp8 v[212:215], acc[26:27], v[172:173], v[212:215]
  v_mfma_f32_16x16x32_fp8_fp8 v[216:219], acc[28:29], v[150:151], v[216:219]
  v_mfma_f32_16x16x32_fp8_fp8 v[216:219], acc[30:31], v[152:153], v[216:219]
  buffer_load_dwordx4 acc[108:111], v56, s[12:15], 0x0 offen
  s_add_u32 s12, s12, s78
  s_addc_u32 s13, s13, 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[220:223], acc[28:29], v[170:171], v[220:223]
  v_mfma_f32_16x16x32_fp8_fp8 v[220:223], acc[30:31], v[172:173], v[220:223]
  v_mul_f32_dpp v62, v23, v34 row_newbcast:0
  v_mov_b32 v63, v62
  v_pk_mul_f32 v[192:193], v[62:63], v[192:193]
  v_pk_mul_f32 v[194:195], v[62:63], v[194:195]
  v_pk_mul_f32 v[200:201], v[62:63], v[200:201]
  v_pk_mul_f32 v[202:203], v[62:63], v[202:203]
  v_mul_f32_dpp v62, v23, v34 row_newbcast:1
  v_mov_b32 v63, v62
  v_pk_mul_f32 v[208:209], v[62:63], v[208:209]
  v_pk_mul_f32 v[210:211], v[62:63], v[210:211]
  v_pk_mul_f32 v[216:217], v[62:63], v[216:217]
  v_pk_mul_f32 v[218:219], v[62:63], v[218:219]
  v_mul_f32_dpp v62, v23, v35 row_newbcast:0
  v_mov_b32 v63, v62
  v_pk_mul_f32 v[196:197], v[62:63], v[196:197]
  v_pk_mul_f32 v[198:199], v[62:63], v[198:199]
  v_pk_mul_f32 v[204:205], v[62:63], v[204:205]
  v_pk_mul_f32 v[206:207], v[62:63], v[206:207]
  v_mul_f32_dpp v62, v23, v35 row_newbcast:1
  v_mov_b32 v63, v62
  v_pk_mul_f32 v[212:213], v[62:63], v[212:213]
  v_pk_mul_f32 v[214:215], v[62:63], v[214:215]
  v_pk_mul_f32 v[220:221], v[62:63], v[220:221]
  v_pk_mul_f32 v[222:223], v[62:63], v[222:223]
  s_waitcnt vmcnt(33)
  v_mfma_f32_16x16x32_fp8_fp8 v[98:101], acc[32:33], v[154:155], 0x0
  ds_write_b64 v4, v[224:225] offset:38144
  v_mfma_f32_16x16x32_fp8_fp8 v[98:101], acc[34:35], v[156:157], v[98:101]
  buffer_load_dwordx4 acc[112:115], v53, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[102:105], acc[32:33], v[174:175], 0x0
  ds_write_b64 v4, v[226:227] offset:46848
  v_mfma_f32_16x16x32_fp8_fp8 v[102:105], acc[34:35], v[176:177], v[102:105]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[36:37], v[154:155], 0x0
  ds_write_b64 v4, v[228:229] offset:40320
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[38:39], v[156:157], v[106:109]
  buffer_load_dwordx4 acc[116:119], v54, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[36:37], v[174:175], 0x0
  ds_write_b64 v4, v[230:231] offset:49024
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[38:39], v[176:177], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[40:41], v[154:155], 0x0
  ds_write_b64 v4, v[232:233] offset:42496
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[42:43], v[156:157], v[114:117]
  buffer_load_dwordx4 acc[120:123], v55, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[40:41], v[174:175], 0x0
  ds_write_b64 v4, v[234:235] offset:51200
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[42:43], v[176:177], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[44:45], v[154:155], 0x0
  ds_write_b64 v4, v[236:237] offset:44672
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[46:47], v[156:157], v[122:125]
  buffer_load_dwordx4 acc[124:127], v56, s[12:15], 0x0 offen
  s_add_u32 s12, s12, s78
  s_addc_u32 s13, s13, 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[44:45], v[174:175], 0x0
  ds_write_b64 v4, v[238:239] offset:53376
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[46:47], v[176:177], v[126:129]
  s_waitcnt vmcnt(33)
  v_mfma_f32_16x16x32_fp8_fp8 v[98:101], acc[48:49], v[158:159], v[98:101]
  v_mfma_f32_16x16x32_fp8_fp8 v[98:101], acc[50:51], v[160:161], v[98:101]
  buffer_load_dwordx4 acc[128:131], v53, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[102:105], acc[48:49], v[178:179], v[102:105]
  v_mfma_f32_16x16x32_fp8_fp8 v[102:105], acc[50:51], v[180:181], v[102:105]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[52:53], v[158:159], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[54:55], v[160:161], v[106:109]
  buffer_load_dwordx4 acc[132:135], v54, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[52:53], v[178:179], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[54:55], v[180:181], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[56:57], v[158:159], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[58:59], v[160:161], v[114:117]
  buffer_load_dwordx4 acc[136:139], v55, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[56:57], v[178:179], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[58:59], v[180:181], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[60:61], v[158:159], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[62:63], v[160:161], v[122:125]
  buffer_load_dwordx4 acc[140:143], v56, s[12:15], 0x0 offen
  s_add_u32 s12, s12, s78
  s_addc_u32 s13, s13, 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[60:61], v[178:179], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[62:63], v[180:181], v[126:129]
  v_mul_f32_dpp v62, v23, v36 row_newbcast:2
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[192:193], v[98:99], v[62:63], v[192:193]
  v_pk_fma_f32 v[194:195], v[100:101], v[62:63], v[194:195]
  v_pk_fma_f32 v[200:201], v[106:107], v[62:63], v[200:201]
  v_pk_fma_f32 v[202:203], v[108:109], v[62:63], v[202:203]
  v_mul_f32_dpp v62, v23, v36 row_newbcast:3
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[208:209], v[114:115], v[62:63], v[208:209]
  v_pk_fma_f32 v[210:211], v[116:117], v[62:63], v[210:211]
  v_pk_fma_f32 v[216:217], v[122:123], v[62:63], v[216:217]
  v_pk_fma_f32 v[218:219], v[124:125], v[62:63], v[218:219]
  v_mul_f32_dpp v62, v23, v37 row_newbcast:2
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[196:197], v[102:103], v[62:63], v[196:197]
  v_pk_fma_f32 v[198:199], v[104:105], v[62:63], v[198:199]
  v_pk_fma_f32 v[204:205], v[110:111], v[62:63], v[204:205]
  v_pk_fma_f32 v[206:207], v[112:113], v[62:63], v[206:207]
  v_mul_f32_dpp v62, v23, v37 row_newbcast:3
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[212:213], v[118:119], v[62:63], v[212:213]
  v_pk_fma_f32 v[214:215], v[120:121], v[62:63], v[214:215]
  v_pk_fma_f32 v[220:221], v[126:127], v[62:63], v[220:221]
  v_pk_fma_f32 v[222:223], v[128:129], v[62:63], v[222:223]
  s_waitcnt vmcnt(33)
  v_mfma_f32_16x16x32_fp8_fp8 v[98:101], acc[64:65], v[162:163], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[98:101], acc[66:67], v[164:165], v[98:101]
  buffer_load_dwordx4 acc[144:147], v53, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[102:105], acc[64:65], v[182:183], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[102:105], acc[66:67], v[184:185], v[102:105]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[68:69], v[162:163], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[70:71], v[164:165], v[106:109]
  buffer_load_dwordx4 acc[148:151], v54, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[68:69], v[182:183], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[70:71], v[184:185], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[72:73], v[162:163], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[74:75], v[164:165], v[114:117]
  buffer_load_dwordx4 acc[152:155], v55, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[72:73], v[182:183], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[74:75], v[184:185], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[76:77], v[162:163], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[78:79], v[164:165], v[122:125]
  buffer_load_dwordx4 acc[156:159], v56, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[76:77], v[182:183], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[78:79], v[184:185], v[126:129]
  v_mul_f32_dpp v62, v23, v38 row_newbcast:4
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[192:193], v[98:99], v[62:63], v[192:193]
  v_pk_fma_f32 v[194:195], v[100:101], v[62:63], v[194:195]
  v_pk_fma_f32 v[200:201], v[106:107], v[62:63], v[200:201]
  v_pk_fma_f32 v[202:203], v[108:109], v[62:63], v[202:203]
  v_mul_f32_dpp v62, v23, v38 row_newbcast:5
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[208:209], v[114:115], v[62:63], v[208:209]
  v_pk_fma_f32 v[210:211], v[116:117], v[62:63], v[210:211]
  v_pk_fma_f32 v[216:217], v[122:123], v[62:63], v[216:217]
  v_pk_fma_f32 v[218:219], v[124:125], v[62:63], v[218:219]
  v_mul_f32_dpp v62, v23, v39 row_newbcast:4
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[196:197], v[102:103], v[62:63], v[196:197]
  v_pk_fma_f32 v[198:199], v[104:105], v[62:63], v[198:199]
  v_pk_fma_f32 v[204:205], v[110:111], v[62:63], v[204:205]
  v_pk_fma_f32 v[206:207], v[112:113], v[62:63], v[206:207]
  v_mul_f32_dpp v62, v23, v39 row_newbcast:5
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[212:213], v[118:119], v[62:63], v[212:213]
  v_pk_fma_f32 v[214:215], v[120:121], v[62:63], v[214:215]
  v_pk_fma_f32 v[220:221], v[126:127], v[62:63], v[220:221]
  v_pk_fma_f32 v[222:223], v[128:129], v[62:63], v[222:223]
  s_add_u32 s60, 0x200, s80
  s_cmp_lt_u32 s60, s81
  s_cselect_b32 s56, s56, 0x0
  s_cselect_b32 s78, s78, 0x0
  s_cselect_b32 s79, s79, 0x0
  s_add_u32 s12, s12, s56
  s_addc_u32 s13, s13, 0x0
  s_add_u32 s16, s16, s79
  s_addc_u32 s17, s17, 0x0
  v_mov_b32 v62, v25
  v_mov_b32 v63, v25
  v_pk_mul_f32 v[192:193], v[62:63], v[192:193]
  v_pk_mul_f32 v[194:195], v[62:63], v[194:195]
  v_pk_mul_f32 v[200:201], v[62:63], v[200:201]
  v_pk_mul_f32 v[202:203], v[62:63], v[202:203]
  v_pk_mul_f32 v[208:209], v[62:63], v[208:209]
  v_pk_mul_f32 v[210:211], v[62:63], v[210:211]
  v_pk_mul_f32 v[216:217], v[62:63], v[216:217]
  v_pk_mul_f32 v[218:219], v[62:63], v[218:219]
  v_mov_b32 v62, v26
  v_mov_b32 v63, v26
  v_pk_mul_f32 v[196:197], v[62:63], v[196:197]
  v_pk_mul_f32 v[198:199], v[62:63], v[198:199]
  v_pk_mul_f32 v[204:205], v[62:63], v[204:205]
  v_pk_mul_f32 v[206:207], v[62:63], v[206:207]
  v_pk_mul_f32 v[212:213], v[62:63], v[212:213]
  v_pk_mul_f32 v[214:215], v[62:63], v[214:215]
  v_pk_mul_f32 v[220:221], v[62:63], v[220:221]
  v_pk_mul_f32 v[222:223], v[62:63], v[222:223]
  v_cmp_u_f32_e64 s[48:49], v192, v192
  v_add3_u32 v57, v192, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v193, v193
  v_add3_u32 v57, v193, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v192, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v194, v194
  v_add3_u32 v57, v194, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v195, v195
  v_add3_u32 v57, v195, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v193, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v196, v196
  v_add3_u32 v57, v196, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v197, v197
  v_add3_u32 v57, v197, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v194, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v198, v198
  v_add3_u32 v57, v198, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v199, v199
  v_add3_u32 v57, v199, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v195, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v200, v200
  v_add3_u32 v57, v200, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v201, v201
  v_add3_u32 v57, v201, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v196, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v202, v202
  v_add3_u32 v57, v202, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v203, v203
  v_add3_u32 v57, v203, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v197, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v204, v204
  v_add3_u32 v57, v204, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v205, v205
  v_add3_u32 v57, v205, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v198, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v206, v206
  v_add3_u32 v57, v206, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v207, v207
  v_add3_u32 v57, v207, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v199, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v208, v208
  v_add3_u32 v57, v208, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v209, v209
  v_add3_u32 v57, v209, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v200, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v210, v210
  v_add3_u32 v57, v210, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v211, v211
  v_add3_u32 v57, v211, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v201, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v212, v212
  v_add3_u32 v57, v212, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v213, v213
  v_add3_u32 v57, v213, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v202, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v214, v214
  v_add3_u32 v57, v214, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v215, v215
  v_add3_u32 v57, v215, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v203, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v216, v216
  v_add3_u32 v57, v216, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v217, v217
  v_add3_u32 v57, v217, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v204, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v218, v218
  v_add3_u32 v57, v218, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v219, v219
  v_add3_u32 v57, v219, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v205, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v220, v220
  v_add3_u32 v57, v220, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v221, v221
  v_add3_u32 v57, v221, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v206, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v222, v222
  v_add3_u32 v57, v222, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v223, v223
  v_add3_u32 v57, v223, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v207, v63, v62, s52
  s_cmp_ge_u32 s80, 0x200
  s_cselect_b32 s59, 0x200, s59
  s_mov_b64 exec, s[20:21]
  global_atomic_pk_add_bf16 v82, v66, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[20:21]
  global_atomic_pk_add_bf16 v82, v67, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[22:23]
  global_atomic_pk_add_bf16 v84, v68, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[22:23]
  global_atomic_pk_add_bf16 v84, v69, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[24:25]
  global_atomic_pk_add_bf16 v86, v70, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[24:25]
  global_atomic_pk_add_bf16 v86, v71, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[26:27]
  global_atomic_pk_add_bf16 v88, v72, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[26:27]
  global_atomic_pk_add_bf16 v88, v73, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[28:29]
  global_atomic_pk_add_bf16 v90, v74, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[28:29]
  global_atomic_pk_add_bf16 v90, v75, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[30:31]
  global_atomic_pk_add_bf16 v92, v76, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[30:31]
  global_atomic_pk_add_bf16 v92, v77, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[32:33]
  global_atomic_pk_add_bf16 v94, v78, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[32:33]
  global_atomic_pk_add_bf16 v94, v79, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[34:35]
  global_atomic_pk_add_bf16 v96, v80, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[34:35]
  global_atomic_pk_add_bf16 v96, v81, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_add_u32 s8, s8, s59
  s_addc_u32 s9, s9, 0x0
  s_addk_i32 s80, 256
  s_cmp_lt_i32 s80, s81
  s_cbranch_scc0 label_aligned_exit
  s_waitcnt vmcnt(32) & lgkmcnt(0)
  s_barrier
  v_mfma_f32_16x16x32_fp8_fp8 v[224:227], acc[80:81], v[146:147], 0x0
  ds_read_b32 v66, v5 offset:38144
  ds_read_b32 v67, v5 offset:42496
  v_mfma_f32_16x16x32_fp8_fp8 v[224:227], acc[82:83], v[148:149], v[224:227]
  buffer_load_dwordx4 acc[0:3], v53, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[228:231], acc[80:81], v[166:167], 0x0
  ds_read_b32 v68, v5 offset:38176
  ds_read_b32 v69, v5 offset:42528
  v_mfma_f32_16x16x32_fp8_fp8 v[228:231], acc[82:83], v[168:169], v[228:231]
  buffer_load_dword v23, v6, s[16:19], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[232:235], acc[84:85], v[146:147], 0x0
  ds_read_b32 v70, v5 offset:38208
  ds_read_b32 v71, v5 offset:42560
  v_mfma_f32_16x16x32_fp8_fp8 v[232:235], acc[86:87], v[148:149], v[232:235]
  buffer_load_dwordx4 acc[4:7], v54, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[236:239], acc[84:85], v[166:167], 0x0
  ds_read_b32 v72, v5 offset:38240
  ds_read_b32 v73, v5 offset:42592
  v_mfma_f32_16x16x32_fp8_fp8 v[236:239], acc[86:87], v[168:169], v[236:239]
  v_mfma_f32_16x16x32_fp8_fp8 v[240:243], acc[88:89], v[146:147], 0x0
  ds_read_b32 v74, v5 offset:46848
  ds_read_b32 v75, v5 offset:51200
  v_mfma_f32_16x16x32_fp8_fp8 v[240:243], acc[90:91], v[148:149], v[240:243]
  buffer_load_dwordx4 acc[8:11], v55, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[244:247], acc[88:89], v[166:167], 0x0
  ds_read_b32 v76, v5 offset:46880
  ds_read_b32 v77, v5 offset:51232
  v_mfma_f32_16x16x32_fp8_fp8 v[244:247], acc[90:91], v[168:169], v[244:247]
  v_mfma_f32_16x16x32_fp8_fp8 v[248:251], acc[92:93], v[146:147], 0x0
  ds_read_b32 v78, v5 offset:46912
  ds_read_b32 v79, v5 offset:51264
  v_mfma_f32_16x16x32_fp8_fp8 v[248:251], acc[94:95], v[148:149], v[248:251]
  buffer_load_dwordx4 acc[12:15], v56, s[12:15], 0x0 offen
  s_add_u32 s12, s12, s78
  s_addc_u32 s13, s13, 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[252:255], acc[92:93], v[166:167], 0x0
  ds_read_b32 v80, v5 offset:46944
  ds_read_b32 v81, v5 offset:51296
  v_mfma_f32_16x16x32_fp8_fp8 v[252:255], acc[94:95], v[168:169], v[252:255]
  s_waitcnt vmcnt(33)
  v_mfma_f32_16x16x32_fp8_fp8 v[224:227], acc[96:97], v[150:151], v[224:227]
  v_mfma_f32_16x16x32_fp8_fp8 v[224:227], acc[98:99], v[152:153], v[224:227]
  buffer_load_dwordx4 acc[16:19], v53, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[228:231], acc[96:97], v[170:171], v[228:231]
  v_mfma_f32_16x16x32_fp8_fp8 v[228:231], acc[98:99], v[172:173], v[228:231]
  v_mfma_f32_16x16x32_fp8_fp8 v[232:235], acc[100:101], v[150:151], v[232:235]
  v_mfma_f32_16x16x32_fp8_fp8 v[232:235], acc[102:103], v[152:153], v[232:235]
  buffer_load_dwordx4 acc[20:23], v54, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[236:239], acc[100:101], v[170:171], v[236:239]
  v_mfma_f32_16x16x32_fp8_fp8 v[236:239], acc[102:103], v[172:173], v[236:239]
  v_mfma_f32_16x16x32_fp8_fp8 v[240:243], acc[104:105], v[150:151], v[240:243]
  v_mfma_f32_16x16x32_fp8_fp8 v[240:243], acc[106:107], v[152:153], v[240:243]
  buffer_load_dwordx4 acc[24:27], v55, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[244:247], acc[104:105], v[170:171], v[244:247]
  v_mfma_f32_16x16x32_fp8_fp8 v[244:247], acc[106:107], v[172:173], v[244:247]
  v_mfma_f32_16x16x32_fp8_fp8 v[248:251], acc[108:109], v[150:151], v[248:251]
  v_mfma_f32_16x16x32_fp8_fp8 v[248:251], acc[110:111], v[152:153], v[248:251]
  buffer_load_dwordx4 acc[28:31], v56, s[12:15], 0x0 offen
  s_add_u32 s12, s12, s78
  s_addc_u32 s13, s13, 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[252:255], acc[108:109], v[170:171], v[252:255]
  v_mfma_f32_16x16x32_fp8_fp8 v[252:255], acc[110:111], v[172:173], v[252:255]
  v_mul_f32_dpp v62, v24, v34 row_newbcast:0
  v_mov_b32 v63, v62
  v_pk_mul_f32 v[224:225], v[62:63], v[224:225]
  v_pk_mul_f32 v[226:227], v[62:63], v[226:227]
  v_pk_mul_f32 v[232:233], v[62:63], v[232:233]
  v_pk_mul_f32 v[234:235], v[62:63], v[234:235]
  v_mul_f32_dpp v62, v24, v34 row_newbcast:1
  v_mov_b32 v63, v62
  v_pk_mul_f32 v[240:241], v[62:63], v[240:241]
  v_pk_mul_f32 v[242:243], v[62:63], v[242:243]
  v_pk_mul_f32 v[248:249], v[62:63], v[248:249]
  v_pk_mul_f32 v[250:251], v[62:63], v[250:251]
  v_mul_f32_dpp v62, v24, v35 row_newbcast:0
  v_mov_b32 v63, v62
  v_pk_mul_f32 v[228:229], v[62:63], v[228:229]
  v_pk_mul_f32 v[230:231], v[62:63], v[230:231]
  v_pk_mul_f32 v[236:237], v[62:63], v[236:237]
  v_pk_mul_f32 v[238:239], v[62:63], v[238:239]
  v_mul_f32_dpp v62, v24, v35 row_newbcast:1
  v_mov_b32 v63, v62
  v_pk_mul_f32 v[244:245], v[62:63], v[244:245]
  v_pk_mul_f32 v[246:247], v[62:63], v[246:247]
  v_pk_mul_f32 v[252:253], v[62:63], v[252:253]
  v_pk_mul_f32 v[254:255], v[62:63], v[254:255]
  s_waitcnt vmcnt(33)
  v_mfma_f32_16x16x32_fp8_fp8 v[98:101], acc[112:113], v[154:155], 0x0
  ds_write_b64 v4, v[192:193] offset:20736
  v_mfma_f32_16x16x32_fp8_fp8 v[98:101], acc[114:115], v[156:157], v[98:101]
  buffer_load_dwordx4 acc[32:35], v53, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[102:105], acc[112:113], v[174:175], 0x0
  ds_write_b64 v4, v[194:195] offset:29440
  v_mfma_f32_16x16x32_fp8_fp8 v[102:105], acc[114:115], v[176:177], v[102:105]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[116:117], v[154:155], 0x0
  ds_write_b64 v4, v[196:197] offset:22912
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[118:119], v[156:157], v[106:109]
  buffer_load_dwordx4 acc[36:39], v54, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[116:117], v[174:175], 0x0
  ds_write_b64 v4, v[198:199] offset:31616
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[118:119], v[176:177], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[120:121], v[154:155], 0x0
  ds_write_b64 v4, v[200:201] offset:25088
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[122:123], v[156:157], v[114:117]
  buffer_load_dwordx4 acc[40:43], v55, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[120:121], v[174:175], 0x0
  ds_write_b64 v4, v[202:203] offset:33792
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[122:123], v[176:177], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[124:125], v[154:155], 0x0
  ds_write_b64 v4, v[204:205] offset:27264
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[126:127], v[156:157], v[122:125]
  buffer_load_dwordx4 acc[44:47], v56, s[12:15], 0x0 offen
  s_add_u32 s12, s12, s78
  s_addc_u32 s13, s13, 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[124:125], v[174:175], 0x0
  ds_write_b64 v4, v[206:207] offset:35968
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[126:127], v[176:177], v[126:129]
  s_waitcnt vmcnt(33)
  v_mfma_f32_16x16x32_fp8_fp8 v[98:101], acc[128:129], v[158:159], v[98:101]
  v_mfma_f32_16x16x32_fp8_fp8 v[98:101], acc[130:131], v[160:161], v[98:101]
  buffer_load_dwordx4 acc[48:51], v53, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[102:105], acc[128:129], v[178:179], v[102:105]
  v_mfma_f32_16x16x32_fp8_fp8 v[102:105], acc[130:131], v[180:181], v[102:105]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[132:133], v[158:159], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[134:135], v[160:161], v[106:109]
  buffer_load_dwordx4 acc[52:55], v54, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[132:133], v[178:179], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[134:135], v[180:181], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[136:137], v[158:159], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[138:139], v[160:161], v[114:117]
  buffer_load_dwordx4 acc[56:59], v55, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[136:137], v[178:179], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[138:139], v[180:181], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[140:141], v[158:159], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[142:143], v[160:161], v[122:125]
  buffer_load_dwordx4 acc[60:63], v56, s[12:15], 0x0 offen
  s_add_u32 s12, s12, s78
  s_addc_u32 s13, s13, 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[140:141], v[178:179], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[142:143], v[180:181], v[126:129]
  v_mul_f32_dpp v62, v24, v36 row_newbcast:2
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[224:225], v[98:99], v[62:63], v[224:225]
  v_pk_fma_f32 v[226:227], v[100:101], v[62:63], v[226:227]
  v_pk_fma_f32 v[232:233], v[106:107], v[62:63], v[232:233]
  v_pk_fma_f32 v[234:235], v[108:109], v[62:63], v[234:235]
  v_mul_f32_dpp v62, v24, v36 row_newbcast:3
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[240:241], v[114:115], v[62:63], v[240:241]
  v_pk_fma_f32 v[242:243], v[116:117], v[62:63], v[242:243]
  v_pk_fma_f32 v[248:249], v[122:123], v[62:63], v[248:249]
  v_pk_fma_f32 v[250:251], v[124:125], v[62:63], v[250:251]
  v_mul_f32_dpp v62, v24, v37 row_newbcast:2
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[228:229], v[102:103], v[62:63], v[228:229]
  v_pk_fma_f32 v[230:231], v[104:105], v[62:63], v[230:231]
  v_pk_fma_f32 v[236:237], v[110:111], v[62:63], v[236:237]
  v_pk_fma_f32 v[238:239], v[112:113], v[62:63], v[238:239]
  v_mul_f32_dpp v62, v24, v37 row_newbcast:3
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[244:245], v[118:119], v[62:63], v[244:245]
  v_pk_fma_f32 v[246:247], v[120:121], v[62:63], v[246:247]
  v_pk_fma_f32 v[252:253], v[126:127], v[62:63], v[252:253]
  v_pk_fma_f32 v[254:255], v[128:129], v[62:63], v[254:255]
  s_waitcnt vmcnt(33)
  v_mfma_f32_16x16x32_fp8_fp8 v[98:101], acc[144:145], v[162:163], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[98:101], acc[146:147], v[164:165], v[98:101]
  buffer_load_dwordx4 acc[64:67], v53, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[102:105], acc[144:145], v[182:183], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[102:105], acc[146:147], v[184:185], v[102:105]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[148:149], v[162:163], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[150:151], v[164:165], v[106:109]
  buffer_load_dwordx4 acc[68:71], v54, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[148:149], v[182:183], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[150:151], v[184:185], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[152:153], v[162:163], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[154:155], v[164:165], v[114:117]
  buffer_load_dwordx4 acc[72:75], v55, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[152:153], v[182:183], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[154:155], v[184:185], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[156:157], v[162:163], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[158:159], v[164:165], v[122:125]
  buffer_load_dwordx4 acc[76:79], v56, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[156:157], v[182:183], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[158:159], v[184:185], v[126:129]
  v_mul_f32_dpp v62, v24, v38 row_newbcast:4
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[224:225], v[98:99], v[62:63], v[224:225]
  v_pk_fma_f32 v[226:227], v[100:101], v[62:63], v[226:227]
  v_pk_fma_f32 v[232:233], v[106:107], v[62:63], v[232:233]
  v_pk_fma_f32 v[234:235], v[108:109], v[62:63], v[234:235]
  v_mul_f32_dpp v62, v24, v38 row_newbcast:5
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[240:241], v[114:115], v[62:63], v[240:241]
  v_pk_fma_f32 v[242:243], v[116:117], v[62:63], v[242:243]
  v_pk_fma_f32 v[248:249], v[122:123], v[62:63], v[248:249]
  v_pk_fma_f32 v[250:251], v[124:125], v[62:63], v[250:251]
  v_mul_f32_dpp v62, v24, v39 row_newbcast:4
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[228:229], v[102:103], v[62:63], v[228:229]
  v_pk_fma_f32 v[230:231], v[104:105], v[62:63], v[230:231]
  v_pk_fma_f32 v[236:237], v[110:111], v[62:63], v[236:237]
  v_pk_fma_f32 v[238:239], v[112:113], v[62:63], v[238:239]
  v_mul_f32_dpp v62, v24, v39 row_newbcast:5
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[244:245], v[118:119], v[62:63], v[244:245]
  v_pk_fma_f32 v[246:247], v[120:121], v[62:63], v[246:247]
  v_pk_fma_f32 v[252:253], v[126:127], v[62:63], v[252:253]
  v_pk_fma_f32 v[254:255], v[128:129], v[62:63], v[254:255]
  s_add_u32 s60, 0x200, s80
  s_cmp_lt_u32 s60, s81
  s_cselect_b32 s56, s56, 0x0
  s_cselect_b32 s78, s78, 0x0
  s_cselect_b32 s79, s79, 0x0
  s_add_u32 s12, s12, s56
  s_addc_u32 s13, s13, 0x0
  s_add_u32 s16, s16, s79
  s_addc_u32 s17, s17, 0x0
  v_mov_b32 v62, v25
  v_mov_b32 v63, v25
  v_pk_mul_f32 v[224:225], v[62:63], v[224:225]
  v_pk_mul_f32 v[226:227], v[62:63], v[226:227]
  v_pk_mul_f32 v[232:233], v[62:63], v[232:233]
  v_pk_mul_f32 v[234:235], v[62:63], v[234:235]
  v_pk_mul_f32 v[240:241], v[62:63], v[240:241]
  v_pk_mul_f32 v[242:243], v[62:63], v[242:243]
  v_pk_mul_f32 v[248:249], v[62:63], v[248:249]
  v_pk_mul_f32 v[250:251], v[62:63], v[250:251]
  v_mov_b32 v62, v26
  v_mov_b32 v63, v26
  v_pk_mul_f32 v[228:229], v[62:63], v[228:229]
  v_pk_mul_f32 v[230:231], v[62:63], v[230:231]
  v_pk_mul_f32 v[236:237], v[62:63], v[236:237]
  v_pk_mul_f32 v[238:239], v[62:63], v[238:239]
  v_pk_mul_f32 v[244:245], v[62:63], v[244:245]
  v_pk_mul_f32 v[246:247], v[62:63], v[246:247]
  v_pk_mul_f32 v[252:253], v[62:63], v[252:253]
  v_pk_mul_f32 v[254:255], v[62:63], v[254:255]
  v_cmp_u_f32_e64 s[48:49], v224, v224
  v_add3_u32 v57, v224, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v225, v225
  v_add3_u32 v57, v225, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v224, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v226, v226
  v_add3_u32 v57, v226, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v227, v227
  v_add3_u32 v57, v227, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v225, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v228, v228
  v_add3_u32 v57, v228, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v229, v229
  v_add3_u32 v57, v229, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v226, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v230, v230
  v_add3_u32 v57, v230, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v231, v231
  v_add3_u32 v57, v231, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v227, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v232, v232
  v_add3_u32 v57, v232, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v233, v233
  v_add3_u32 v57, v233, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v228, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v234, v234
  v_add3_u32 v57, v234, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v235, v235
  v_add3_u32 v57, v235, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v229, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v236, v236
  v_add3_u32 v57, v236, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v237, v237
  v_add3_u32 v57, v237, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v230, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v238, v238
  v_add3_u32 v57, v238, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v239, v239
  v_add3_u32 v57, v239, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v231, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v240, v240
  v_add3_u32 v57, v240, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v241, v241
  v_add3_u32 v57, v241, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v232, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v242, v242
  v_add3_u32 v57, v242, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v243, v243
  v_add3_u32 v57, v243, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v233, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v244, v244
  v_add3_u32 v57, v244, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v245, v245
  v_add3_u32 v57, v245, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v234, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v246, v246
  v_add3_u32 v57, v246, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v247, v247
  v_add3_u32 v57, v247, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v235, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v248, v248
  v_add3_u32 v57, v248, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v249, v249
  v_add3_u32 v57, v249, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v236, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v250, v250
  v_add3_u32 v57, v250, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v251, v251
  v_add3_u32 v57, v251, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v237, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v252, v252
  v_add3_u32 v57, v252, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v253, v253
  v_add3_u32 v57, v253, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v238, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v254, v254
  v_add3_u32 v57, v254, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v255, v255
  v_add3_u32 v57, v255, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v239, v63, v62, s52
  s_cmp_ge_u32 s80, 0x200
  s_cselect_b32 s59, 0x200, s59
  s_mov_b64 exec, s[20:21]
  global_atomic_pk_add_bf16 v82, v66, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[20:21]
  global_atomic_pk_add_bf16 v82, v67, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[22:23]
  global_atomic_pk_add_bf16 v84, v68, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[22:23]
  global_atomic_pk_add_bf16 v84, v69, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[24:25]
  global_atomic_pk_add_bf16 v86, v70, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[24:25]
  global_atomic_pk_add_bf16 v86, v71, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[26:27]
  global_atomic_pk_add_bf16 v88, v72, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[26:27]
  global_atomic_pk_add_bf16 v88, v73, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[28:29]
  global_atomic_pk_add_bf16 v90, v74, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[28:29]
  global_atomic_pk_add_bf16 v90, v75, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[30:31]
  global_atomic_pk_add_bf16 v92, v76, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[30:31]
  global_atomic_pk_add_bf16 v92, v77, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[32:33]
  global_atomic_pk_add_bf16 v94, v78, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[32:33]
  global_atomic_pk_add_bf16 v94, v79, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[34:35]
  global_atomic_pk_add_bf16 v96, v80, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[34:35]
  global_atomic_pk_add_bf16 v96, v81, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_add_u32 s8, s8, s59
  s_addc_u32 s9, s9, 0x0
  s_addk_i32 s80, 256
  s_cmp_lt_i32 s80, s81
  s_cbranch_scc0 label_aligned_exit
  s_branch label_gemm2_pi0
  label_aligned_exit:
  s_nop 0
  s_nop 0
  s_branch label_main_loops_exit
  label_gemm0_pi1:
  s_waitcnt vmcnt(12) & lgkmcnt(0)
  s_barrier
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[0:1], v[192:193], 0x0
  buffer_load_dwordx4 acc[80:83], v48, s[92:95], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[2:3], v[194:195], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[4:5], v[196:197], v[106:109]
  buffer_load_dword v40, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x100, s51
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[6:7], v[198:199], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[0:1], v[208:209], 0x0
  buffer_load_dwordx4 acc[84:87], v48, s[92:95], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[2:3], v[210:211], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[4:5], v[212:213], v[110:113]
  buffer_load_dword v41, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x200, s51
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[6:7], v[214:215], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[16:17], v[192:193], 0x0
  buffer_load_dwordx4 acc[96:99], v49, s[92:95], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[18:19], v[194:195], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[20:21], v[196:197], v[114:117]
  buffer_load_dword v42, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x300, s51
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[22:23], v[198:199], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[16:17], v[208:209], 0x0
  buffer_load_dwordx4 acc[100:103], v49, s[92:95], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[18:19], v[210:211], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[20:21], v[212:213], v[118:121]
  buffer_load_dword v43, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x400, s51
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[22:23], v[214:215], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[32:33], v[192:193], 0x0
  buffer_load_dwordx4 acc[112:115], v50, s[92:95], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[34:35], v[194:195], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[36:37], v[196:197], v[122:125]
  buffer_load_dword v44, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x500, s51
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[38:39], v[198:199], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[32:33], v[208:209], 0x0
  buffer_load_dwordx4 acc[116:119], v50, s[92:95], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[34:35], v[210:211], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[36:37], v[212:213], v[126:129]
  buffer_load_dword v45, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x600, s51
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[38:39], v[214:215], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[48:49], v[192:193], 0x0
  buffer_load_dwordx4 acc[128:131], v51, s[92:95], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[50:51], v[194:195], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[52:53], v[196:197], v[130:133]
  buffer_load_dword v46, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x700, s51
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[54:55], v[198:199], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[48:49], v[208:209], 0x0
  buffer_load_dwordx4 acc[132:135], v51, s[92:95], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[50:51], v[210:211], v[134:137]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[52:53], v[212:213], v[134:137]
  buffer_load_dword v47, s[20:23], 0x0 offen lds
  s_add_u32 m0, s51, s76
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[54:55], v[214:215], v[134:137]
  s_waitcnt vmcnt(26)
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[64:65], v[192:193], 0x0
  buffer_load_dwordx4 acc[144:147], v52, s[92:95], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[66:67], v[194:195], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[68:69], v[196:197], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[70:71], v[198:199], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[64:65], v[208:209], 0x0
  buffer_load_dwordx4 acc[148:151], v52, s[92:95], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[66:67], v[210:211], v[142:145]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[68:69], v[212:213], v[142:145]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[70:71], v[214:215], v[142:145]
  buffer_load_dword v7, s[28:31], 0x0 offen lds
  s_add_u32 m0, 0x0, s50
  buffer_load_dword v24, v13, s[32:35], 0x0 offen
  v_mul_f32_dpp v62, v23, v15 row_newbcast:0
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[146:147], v[106:107], v[62:63], v[146:147]
  v_pk_fma_f32 v[148:149], v[108:109], v[62:63], v[148:149]
  v_pk_fma_f32 v[154:155], v[114:115], v[62:63], v[154:155]
  v_pk_fma_f32 v[156:157], v[116:117], v[62:63], v[156:157]
  v_mul_f32_dpp v62, v23, v15 row_newbcast:1
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[162:163], v[122:123], v[62:63], v[162:163]
  v_pk_fma_f32 v[164:165], v[124:125], v[62:63], v[164:165]
  v_pk_fma_f32 v[170:171], v[130:131], v[62:63], v[170:171]
  v_pk_fma_f32 v[172:173], v[132:133], v[62:63], v[172:173]
  v_mul_f32_dpp v62, v23, v15 row_newbcast:2
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[178:179], v[138:139], v[62:63], v[178:179]
  v_pk_fma_f32 v[180:181], v[140:141], v[62:63], v[180:181]
  v_mul_f32_dpp v62, v23, v16 row_newbcast:0
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[150:151], v[110:111], v[62:63], v[150:151]
  v_pk_fma_f32 v[152:153], v[112:113], v[62:63], v[152:153]
  v_pk_fma_f32 v[158:159], v[118:119], v[62:63], v[158:159]
  v_pk_fma_f32 v[160:161], v[120:121], v[62:63], v[160:161]
  v_mul_f32_dpp v62, v23, v16 row_newbcast:1
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[166:167], v[126:127], v[62:63], v[166:167]
  v_pk_fma_f32 v[168:169], v[128:129], v[62:63], v[168:169]
  v_pk_fma_f32 v[174:175], v[134:135], v[62:63], v[174:175]
  v_pk_fma_f32 v[176:177], v[136:137], v[62:63], v[176:177]
  v_mul_f32_dpp v62, v23, v16 row_newbcast:2
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[182:183], v[142:143], v[62:63], v[182:183]
  v_pk_fma_f32 v[184:185], v[144:145], v[62:63], v[184:185]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[8:9], v[200:201], 0x0
  buffer_load_dwordx4 acc[88:91], v48, s[92:95], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[10:11], v[202:203], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[12:13], v[204:205], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[14:15], v[206:207], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[8:9], v[216:217], 0x0
  buffer_load_dwordx4 acc[92:95], v48, s[92:95], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[10:11], v[218:219], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[12:13], v[220:221], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[14:15], v[222:223], v[110:113]
  s_waitcnt vmcnt(26)
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[24:25], v[200:201], 0x0
  buffer_load_dwordx4 acc[104:107], v49, s[92:95], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[26:27], v[202:203], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[28:29], v[204:205], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[30:31], v[206:207], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[24:25], v[216:217], 0x0
  buffer_load_dwordx4 acc[108:111], v49, s[92:95], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[26:27], v[218:219], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[28:29], v[220:221], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[30:31], v[222:223], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[40:41], v[200:201], 0x0
  buffer_load_dwordx4 acc[120:123], v50, s[92:95], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[42:43], v[202:203], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[44:45], v[204:205], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[46:47], v[206:207], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[40:41], v[216:217], 0x0
  buffer_load_dwordx4 acc[124:127], v50, s[92:95], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[42:43], v[218:219], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[44:45], v[220:221], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[46:47], v[222:223], v[126:129]
  s_waitcnt vmcnt(26)
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[56:57], v[200:201], 0x0
  buffer_load_dwordx4 acc[136:139], v51, s[92:95], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[58:59], v[202:203], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[60:61], v[204:205], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[62:63], v[206:207], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[56:57], v[216:217], 0x0
  buffer_load_dwordx4 acc[140:143], v51, s[92:95], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[58:59], v[218:219], v[134:137]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[60:61], v[220:221], v[134:137]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[62:63], v[222:223], v[134:137]
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[72:73], v[200:201], 0x0
  buffer_load_dwordx4 acc[152:155], v52, s[92:95], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[74:75], v[202:203], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[76:77], v[204:205], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[78:79], v[206:207], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[72:73], v[216:217], 0x0
  buffer_load_dwordx4 acc[156:159], v52, s[92:95], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[74:75], v[218:219], v[142:145]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[76:77], v[220:221], v[142:145]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[78:79], v[222:223], v[142:145]
  v_mul_f32_dpp v62, v23, v17 row_newbcast:4
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[146:147], v[106:107], v[62:63], v[146:147]
  v_pk_fma_f32 v[148:149], v[108:109], v[62:63], v[148:149]
  v_pk_fma_f32 v[154:155], v[114:115], v[62:63], v[154:155]
  v_pk_fma_f32 v[156:157], v[116:117], v[62:63], v[156:157]
  v_mul_f32_dpp v62, v23, v17 row_newbcast:5
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[162:163], v[122:123], v[62:63], v[162:163]
  v_pk_fma_f32 v[164:165], v[124:125], v[62:63], v[164:165]
  v_pk_fma_f32 v[170:171], v[130:131], v[62:63], v[170:171]
  v_pk_fma_f32 v[172:173], v[132:133], v[62:63], v[172:173]
  v_mul_f32_dpp v62, v23, v17 row_newbcast:6
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[178:179], v[138:139], v[62:63], v[178:179]
  v_pk_fma_f32 v[180:181], v[140:141], v[62:63], v[180:181]
  v_mul_f32_dpp v62, v23, v18 row_newbcast:4
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[150:151], v[110:111], v[62:63], v[150:151]
  v_pk_fma_f32 v[152:153], v[112:113], v[62:63], v[152:153]
  v_pk_fma_f32 v[158:159], v[118:119], v[62:63], v[158:159]
  v_pk_fma_f32 v[160:161], v[120:121], v[62:63], v[160:161]
  v_mul_f32_dpp v62, v23, v18 row_newbcast:5
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[166:167], v[126:127], v[62:63], v[166:167]
  v_pk_fma_f32 v[168:169], v[128:129], v[62:63], v[168:169]
  v_pk_fma_f32 v[174:175], v[134:135], v[62:63], v[174:175]
  v_pk_fma_f32 v[176:177], v[136:137], v[62:63], v[176:177]
  v_mul_f32_dpp v62, v23, v18 row_newbcast:6
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[182:183], v[142:143], v[62:63], v[182:183]
  v_pk_fma_f32 v[184:185], v[144:145], v[62:63], v[184:185]
  s_add_u32 s60, 0x100, s80
  s_cmp_lt_u32 s60, s81
  s_cselect_b32 s4, s4, 0x0
  s_add_u32 s32, s32, s4
  s_addc_u32 s33, s33, 0x0
  s_waitcnt vmcnt(12)
  s_barrier
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[80:81], v[192:193], 0x0
  buffer_load_dwordx4 acc[0:3], v48, s[24:27], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[82:83], v[194:195], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[84:85], v[196:197], v[106:109]
  buffer_load_dword v23, v11, s[32:35], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[86:87], v[198:199], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[80:81], v[208:209], 0x0
  buffer_load_dwordx4 acc[4:7], v48, s[24:27], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[82:83], v[210:211], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[84:85], v[212:213], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[86:87], v[214:215], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[96:97], v[192:193], 0x0
  buffer_load_dwordx4 acc[16:19], v49, s[24:27], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[98:99], v[194:195], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[100:101], v[196:197], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[102:103], v[198:199], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[96:97], v[208:209], 0x0
  buffer_load_dwordx4 acc[20:23], v49, s[24:27], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[98:99], v[210:211], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[100:101], v[212:213], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[102:103], v[214:215], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[112:113], v[192:193], 0x0
  buffer_load_dwordx4 acc[32:35], v50, s[24:27], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[114:115], v[194:195], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[116:117], v[196:197], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[118:119], v[198:199], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[112:113], v[208:209], 0x0
  buffer_load_dwordx4 acc[36:39], v50, s[24:27], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[114:115], v[210:211], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[116:117], v[212:213], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[118:119], v[214:215], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[128:129], v[192:193], 0x0
  buffer_load_dwordx4 acc[48:51], v51, s[24:27], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[130:131], v[194:195], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[132:133], v[196:197], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[134:135], v[198:199], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[128:129], v[208:209], 0x0
  buffer_load_dwordx4 acc[52:55], v51, s[24:27], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[130:131], v[210:211], v[134:137]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[132:133], v[212:213], v[134:137]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[134:135], v[214:215], v[134:137]
  s_waitcnt vmcnt(17)
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[144:145], v[192:193], 0x0
  buffer_load_dwordx4 acc[64:67], v52, s[24:27], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[146:147], v[194:195], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[148:149], v[196:197], v[138:141]
  ds_read_b128 v[224:227], v2 offset:9344
  ds_read_b32 v19, v3 offset:17664
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[150:151], v[198:199], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[144:145], v[208:209], 0x0
  buffer_load_dwordx4 acc[68:71], v52, s[24:27], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[146:147], v[210:211], v[142:145]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[148:149], v[212:213], v[142:145]
  ds_read_b128 v[228:231], v2 offset:9408
  ds_read_b32 v20, v3 offset:17920
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[150:151], v[214:215], v[142:145]
  v_mul_f32_dpp v62, v24, v15 row_newbcast:0
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[66:67], v[106:107], v[62:63], v[66:67]
  v_pk_fma_f32 v[68:69], v[108:109], v[62:63], v[68:69]
  v_pk_fma_f32 v[74:75], v[114:115], v[62:63], v[74:75]
  v_pk_fma_f32 v[76:77], v[116:117], v[62:63], v[76:77]
  v_mul_f32_dpp v62, v24, v15 row_newbcast:1
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[82:83], v[122:123], v[62:63], v[82:83]
  v_pk_fma_f32 v[84:85], v[124:125], v[62:63], v[84:85]
  v_pk_fma_f32 v[90:91], v[130:131], v[62:63], v[90:91]
  v_pk_fma_f32 v[92:93], v[132:133], v[62:63], v[92:93]
  v_mul_f32_dpp v62, v24, v15 row_newbcast:2
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[98:99], v[138:139], v[62:63], v[98:99]
  v_pk_fma_f32 v[100:101], v[140:141], v[62:63], v[100:101]
  v_mul_f32_dpp v62, v24, v16 row_newbcast:0
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[70:71], v[110:111], v[62:63], v[70:71]
  v_pk_fma_f32 v[72:73], v[112:113], v[62:63], v[72:73]
  v_pk_fma_f32 v[78:79], v[118:119], v[62:63], v[78:79]
  v_pk_fma_f32 v[80:81], v[120:121], v[62:63], v[80:81]
  v_mul_f32_dpp v62, v24, v16 row_newbcast:1
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[86:87], v[126:127], v[62:63], v[86:87]
  v_pk_fma_f32 v[88:89], v[128:129], v[62:63], v[88:89]
  v_pk_fma_f32 v[94:95], v[134:135], v[62:63], v[94:95]
  v_pk_fma_f32 v[96:97], v[136:137], v[62:63], v[96:97]
  v_mul_f32_dpp v62, v24, v16 row_newbcast:2
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[102:103], v[142:143], v[62:63], v[102:103]
  v_pk_fma_f32 v[104:105], v[144:145], v[62:63], v[104:105]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[88:89], v[200:201], 0x0
  buffer_load_dwordx4 acc[8:11], v48, s[24:27], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[90:91], v[202:203], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[92:93], v[204:205], v[106:109]
  ds_read_b128 v[232:235], v2 offset:9472
  ds_read_b32 v21, v3 offset:18176
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[94:95], v[206:207], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[88:89], v[216:217], 0x0
  buffer_load_dwordx4 acc[12:15], v48, s[24:27], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[90:91], v[218:219], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[92:93], v[220:221], v[110:113]
  ds_read_b128 v[236:239], v2 offset:9536
  ds_read_b32 v22, v3 offset:18432
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[94:95], v[222:223], v[110:113]
  s_waitcnt vmcnt(17)
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[104:105], v[200:201], 0x0
  buffer_load_dwordx4 acc[24:27], v49, s[24:27], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[106:107], v[202:203], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[108:109], v[204:205], v[114:117]
  ds_read_b128 v[240:243], v2 offset:10368
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[110:111], v[206:207], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[104:105], v[216:217], 0x0
  buffer_load_dwordx4 acc[28:31], v49, s[24:27], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[106:107], v[218:219], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[108:109], v[220:221], v[118:121]
  ds_read_b128 v[244:247], v2 offset:10432
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[110:111], v[222:223], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[120:121], v[200:201], 0x0
  buffer_load_dwordx4 acc[40:43], v50, s[24:27], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[122:123], v[202:203], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[124:125], v[204:205], v[122:125]
  ds_read_b128 v[248:251], v2 offset:10496
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[126:127], v[206:207], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[120:121], v[216:217], 0x0
  buffer_load_dwordx4 acc[44:47], v50, s[24:27], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[122:123], v[218:219], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[124:125], v[220:221], v[126:129]
  ds_read_b128 v[252:255], v2 offset:10560
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[126:127], v[222:223], v[126:129]
  s_waitcnt vmcnt(17)
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[136:137], v[200:201], 0x0
  buffer_load_dwordx4 acc[56:59], v51, s[24:27], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[138:139], v[202:203], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[140:141], v[204:205], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[142:143], v[206:207], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[136:137], v[216:217], 0x0
  buffer_load_dwordx4 acc[60:63], v51, s[24:27], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[138:139], v[218:219], v[134:137]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[140:141], v[220:221], v[134:137]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[142:143], v[222:223], v[134:137]
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[152:153], v[200:201], 0x0
  buffer_load_dwordx4 acc[72:75], v52, s[24:27], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[154:155], v[202:203], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[156:157], v[204:205], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[158:159], v[206:207], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[152:153], v[216:217], 0x0
  buffer_load_dwordx4 acc[76:79], v52, s[24:27], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[154:155], v[218:219], v[142:145]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[156:157], v[220:221], v[142:145]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[158:159], v[222:223], v[142:145]
  v_mul_f32_dpp v62, v24, v17 row_newbcast:4
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[66:67], v[106:107], v[62:63], v[66:67]
  v_pk_fma_f32 v[68:69], v[108:109], v[62:63], v[68:69]
  v_pk_fma_f32 v[74:75], v[114:115], v[62:63], v[74:75]
  v_pk_fma_f32 v[76:77], v[116:117], v[62:63], v[76:77]
  v_mul_f32_dpp v62, v24, v17 row_newbcast:5
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[82:83], v[122:123], v[62:63], v[82:83]
  v_pk_fma_f32 v[84:85], v[124:125], v[62:63], v[84:85]
  v_pk_fma_f32 v[90:91], v[130:131], v[62:63], v[90:91]
  v_pk_fma_f32 v[92:93], v[132:133], v[62:63], v[92:93]
  v_mul_f32_dpp v62, v24, v17 row_newbcast:6
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[98:99], v[138:139], v[62:63], v[98:99]
  v_pk_fma_f32 v[100:101], v[140:141], v[62:63], v[100:101]
  v_mul_f32_dpp v62, v24, v18 row_newbcast:4
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[70:71], v[110:111], v[62:63], v[70:71]
  v_pk_fma_f32 v[72:73], v[112:113], v[62:63], v[72:73]
  v_pk_fma_f32 v[78:79], v[118:119], v[62:63], v[78:79]
  v_pk_fma_f32 v[80:81], v[120:121], v[62:63], v[80:81]
  v_mul_f32_dpp v62, v24, v18 row_newbcast:5
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[86:87], v[126:127], v[62:63], v[86:87]
  v_pk_fma_f32 v[88:89], v[128:129], v[62:63], v[88:89]
  v_pk_fma_f32 v[94:95], v[134:135], v[62:63], v[94:95]
  v_pk_fma_f32 v[96:97], v[136:137], v[62:63], v[96:97]
  v_mul_f32_dpp v62, v24, v18 row_newbcast:6
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[102:103], v[142:143], v[62:63], v[102:103]
  v_pk_fma_f32 v[104:105], v[144:145], v[62:63], v[104:105]
  s_add_u32 s60, 0x200, s80
  s_cmp_lt_u32 s60, s81
  s_cselect_b32 s57, s57, 0x0
  s_cselect_b32 s3, s3, 0x0
  s_add_u32 s60, 0x200, s80
  s_cmp_lt_u32 s60, s81
  s_cselect_b32 s58, s58, 0x0
  s_add_u32 s20, s20, s57
  s_addc_u32 s21, s21, 0x0
  s_add_u32 s28, s28, s3
  s_addc_u32 s29, s29, 0x0
  s_add_u32 s24, s24, s58
  s_addc_u32 s25, s25, 0x0
  s_add_u32 s92, s92, s90
  s_addc_u32 s93, s93, 0x0
  s_addk_i32 s80, 256
  s_cmp_lt_i32 s80, s81
  s_cbranch_scc0 label_actv_pi1
  s_waitcnt vmcnt(12) & lgkmcnt(0)
  s_barrier
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[0:1], v[224:225], 0x0
  buffer_load_dwordx4 acc[80:83], v48, s[92:95], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[2:3], v[226:227], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[4:5], v[228:229], v[106:109]
  buffer_load_dword v40, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x100, s50
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[6:7], v[230:231], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[0:1], v[240:241], 0x0
  buffer_load_dwordx4 acc[84:87], v48, s[92:95], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[2:3], v[242:243], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[4:5], v[244:245], v[110:113]
  buffer_load_dword v41, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x200, s50
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[6:7], v[246:247], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[16:17], v[224:225], 0x0
  buffer_load_dwordx4 acc[96:99], v49, s[92:95], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[18:19], v[226:227], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[20:21], v[228:229], v[114:117]
  buffer_load_dword v42, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x300, s50
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[22:23], v[230:231], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[16:17], v[240:241], 0x0
  buffer_load_dwordx4 acc[100:103], v49, s[92:95], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[18:19], v[242:243], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[20:21], v[244:245], v[118:121]
  buffer_load_dword v43, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x400, s50
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[22:23], v[246:247], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[32:33], v[224:225], 0x0
  buffer_load_dwordx4 acc[112:115], v50, s[92:95], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[34:35], v[226:227], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[36:37], v[228:229], v[122:125]
  buffer_load_dword v44, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x500, s50
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[38:39], v[230:231], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[32:33], v[240:241], 0x0
  buffer_load_dwordx4 acc[116:119], v50, s[92:95], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[34:35], v[242:243], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[36:37], v[244:245], v[126:129]
  buffer_load_dword v45, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x600, s50
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[38:39], v[246:247], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[48:49], v[224:225], 0x0
  buffer_load_dwordx4 acc[128:131], v51, s[92:95], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[50:51], v[226:227], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[52:53], v[228:229], v[130:133]
  buffer_load_dword v46, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x700, s50
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[54:55], v[230:231], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[48:49], v[240:241], 0x0
  buffer_load_dwordx4 acc[132:135], v51, s[92:95], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[50:51], v[242:243], v[134:137]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[52:53], v[244:245], v[134:137]
  buffer_load_dword v47, s[20:23], 0x0 offen lds
  s_add_u32 m0, s50, s76
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[54:55], v[246:247], v[134:137]
  s_waitcnt vmcnt(26)
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[64:65], v[224:225], 0x0
  buffer_load_dwordx4 acc[144:147], v52, s[92:95], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[66:67], v[226:227], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[68:69], v[228:229], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[70:71], v[230:231], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[64:65], v[240:241], 0x0
  buffer_load_dwordx4 acc[148:151], v52, s[92:95], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[66:67], v[242:243], v[142:145]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[68:69], v[244:245], v[142:145]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[70:71], v[246:247], v[142:145]
  buffer_load_dword v7, s[28:31], 0x0 offen lds
  s_add_u32 m0, 0x0, s51
  buffer_load_dword v24, v13, s[32:35], 0x0 offen
  v_mul_f32_dpp v62, v23, v19 row_newbcast:0
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[146:147], v[106:107], v[62:63], v[146:147]
  v_pk_fma_f32 v[148:149], v[108:109], v[62:63], v[148:149]
  v_pk_fma_f32 v[154:155], v[114:115], v[62:63], v[154:155]
  v_pk_fma_f32 v[156:157], v[116:117], v[62:63], v[156:157]
  v_mul_f32_dpp v62, v23, v19 row_newbcast:1
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[162:163], v[122:123], v[62:63], v[162:163]
  v_pk_fma_f32 v[164:165], v[124:125], v[62:63], v[164:165]
  v_pk_fma_f32 v[170:171], v[130:131], v[62:63], v[170:171]
  v_pk_fma_f32 v[172:173], v[132:133], v[62:63], v[172:173]
  v_mul_f32_dpp v62, v23, v19 row_newbcast:2
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[178:179], v[138:139], v[62:63], v[178:179]
  v_pk_fma_f32 v[180:181], v[140:141], v[62:63], v[180:181]
  v_mul_f32_dpp v62, v23, v20 row_newbcast:0
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[150:151], v[110:111], v[62:63], v[150:151]
  v_pk_fma_f32 v[152:153], v[112:113], v[62:63], v[152:153]
  v_pk_fma_f32 v[158:159], v[118:119], v[62:63], v[158:159]
  v_pk_fma_f32 v[160:161], v[120:121], v[62:63], v[160:161]
  v_mul_f32_dpp v62, v23, v20 row_newbcast:1
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[166:167], v[126:127], v[62:63], v[166:167]
  v_pk_fma_f32 v[168:169], v[128:129], v[62:63], v[168:169]
  v_pk_fma_f32 v[174:175], v[134:135], v[62:63], v[174:175]
  v_pk_fma_f32 v[176:177], v[136:137], v[62:63], v[176:177]
  v_mul_f32_dpp v62, v23, v20 row_newbcast:2
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[182:183], v[142:143], v[62:63], v[182:183]
  v_pk_fma_f32 v[184:185], v[144:145], v[62:63], v[184:185]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[8:9], v[232:233], 0x0
  buffer_load_dwordx4 acc[88:91], v48, s[92:95], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[10:11], v[234:235], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[12:13], v[236:237], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[14:15], v[238:239], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[8:9], v[248:249], 0x0
  buffer_load_dwordx4 acc[92:95], v48, s[92:95], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[10:11], v[250:251], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[12:13], v[252:253], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[14:15], v[254:255], v[110:113]
  s_waitcnt vmcnt(26)
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[24:25], v[232:233], 0x0
  buffer_load_dwordx4 acc[104:107], v49, s[92:95], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[26:27], v[234:235], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[28:29], v[236:237], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[30:31], v[238:239], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[24:25], v[248:249], 0x0
  buffer_load_dwordx4 acc[108:111], v49, s[92:95], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[26:27], v[250:251], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[28:29], v[252:253], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[30:31], v[254:255], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[40:41], v[232:233], 0x0
  buffer_load_dwordx4 acc[120:123], v50, s[92:95], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[42:43], v[234:235], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[44:45], v[236:237], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[46:47], v[238:239], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[40:41], v[248:249], 0x0
  buffer_load_dwordx4 acc[124:127], v50, s[92:95], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[42:43], v[250:251], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[44:45], v[252:253], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[46:47], v[254:255], v[126:129]
  s_waitcnt vmcnt(26)
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[56:57], v[232:233], 0x0
  buffer_load_dwordx4 acc[136:139], v51, s[92:95], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[58:59], v[234:235], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[60:61], v[236:237], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[62:63], v[238:239], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[56:57], v[248:249], 0x0
  buffer_load_dwordx4 acc[140:143], v51, s[92:95], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[58:59], v[250:251], v[134:137]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[60:61], v[252:253], v[134:137]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[62:63], v[254:255], v[134:137]
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[72:73], v[232:233], 0x0
  buffer_load_dwordx4 acc[152:155], v52, s[92:95], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[74:75], v[234:235], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[76:77], v[236:237], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[78:79], v[238:239], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[72:73], v[248:249], 0x0
  buffer_load_dwordx4 acc[156:159], v52, s[92:95], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[74:75], v[250:251], v[142:145]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[76:77], v[252:253], v[142:145]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[78:79], v[254:255], v[142:145]
  v_mul_f32_dpp v62, v23, v21 row_newbcast:4
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[146:147], v[106:107], v[62:63], v[146:147]
  v_pk_fma_f32 v[148:149], v[108:109], v[62:63], v[148:149]
  v_pk_fma_f32 v[154:155], v[114:115], v[62:63], v[154:155]
  v_pk_fma_f32 v[156:157], v[116:117], v[62:63], v[156:157]
  v_mul_f32_dpp v62, v23, v21 row_newbcast:5
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[162:163], v[122:123], v[62:63], v[162:163]
  v_pk_fma_f32 v[164:165], v[124:125], v[62:63], v[164:165]
  v_pk_fma_f32 v[170:171], v[130:131], v[62:63], v[170:171]
  v_pk_fma_f32 v[172:173], v[132:133], v[62:63], v[172:173]
  v_mul_f32_dpp v62, v23, v21 row_newbcast:6
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[178:179], v[138:139], v[62:63], v[178:179]
  v_pk_fma_f32 v[180:181], v[140:141], v[62:63], v[180:181]
  v_mul_f32_dpp v62, v23, v22 row_newbcast:4
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[150:151], v[110:111], v[62:63], v[150:151]
  v_pk_fma_f32 v[152:153], v[112:113], v[62:63], v[152:153]
  v_pk_fma_f32 v[158:159], v[118:119], v[62:63], v[158:159]
  v_pk_fma_f32 v[160:161], v[120:121], v[62:63], v[160:161]
  v_mul_f32_dpp v62, v23, v22 row_newbcast:5
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[166:167], v[126:127], v[62:63], v[166:167]
  v_pk_fma_f32 v[168:169], v[128:129], v[62:63], v[168:169]
  v_pk_fma_f32 v[174:175], v[134:135], v[62:63], v[174:175]
  v_pk_fma_f32 v[176:177], v[136:137], v[62:63], v[176:177]
  v_mul_f32_dpp v62, v23, v22 row_newbcast:6
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[182:183], v[142:143], v[62:63], v[182:183]
  v_pk_fma_f32 v[184:185], v[144:145], v[62:63], v[184:185]
  s_add_u32 s60, 0x100, s80
  s_cmp_lt_u32 s60, s81
  s_cselect_b32 s4, s4, 0x0
  s_add_u32 s32, s32, s4
  s_addc_u32 s33, s33, 0x0
  s_waitcnt vmcnt(12)
  s_barrier
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[80:81], v[224:225], 0x0
  buffer_load_dwordx4 acc[0:3], v48, s[24:27], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[82:83], v[226:227], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[84:85], v[228:229], v[106:109]
  buffer_load_dword v23, v11, s[32:35], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[86:87], v[230:231], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[80:81], v[240:241], 0x0
  buffer_load_dwordx4 acc[4:7], v48, s[24:27], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[82:83], v[242:243], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[84:85], v[244:245], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[86:87], v[246:247], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[96:97], v[224:225], 0x0
  buffer_load_dwordx4 acc[16:19], v49, s[24:27], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[98:99], v[226:227], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[100:101], v[228:229], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[102:103], v[230:231], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[96:97], v[240:241], 0x0
  buffer_load_dwordx4 acc[20:23], v49, s[24:27], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[98:99], v[242:243], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[100:101], v[244:245], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[102:103], v[246:247], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[112:113], v[224:225], 0x0
  buffer_load_dwordx4 acc[32:35], v50, s[24:27], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[114:115], v[226:227], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[116:117], v[228:229], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[118:119], v[230:231], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[112:113], v[240:241], 0x0
  buffer_load_dwordx4 acc[36:39], v50, s[24:27], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[114:115], v[242:243], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[116:117], v[244:245], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[118:119], v[246:247], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[128:129], v[224:225], 0x0
  buffer_load_dwordx4 acc[48:51], v51, s[24:27], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[130:131], v[226:227], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[132:133], v[228:229], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[134:135], v[230:231], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[128:129], v[240:241], 0x0
  buffer_load_dwordx4 acc[52:55], v51, s[24:27], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[130:131], v[242:243], v[134:137]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[132:133], v[244:245], v[134:137]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[134:135], v[246:247], v[134:137]
  s_waitcnt vmcnt(17)
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[144:145], v[224:225], 0x0
  buffer_load_dwordx4 acc[64:67], v52, s[24:27], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[146:147], v[226:227], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[148:149], v[228:229], v[138:141]
  ds_read_b128 v[192:195], v2 offset:0
  ds_read_b32 v15, v3 offset:8320
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[150:151], v[230:231], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[144:145], v[240:241], 0x0
  buffer_load_dwordx4 acc[68:71], v52, s[24:27], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[146:147], v[242:243], v[142:145]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[148:149], v[244:245], v[142:145]
  ds_read_b128 v[196:199], v2 offset:64
  ds_read_b32 v16, v3 offset:8576
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[150:151], v[246:247], v[142:145]
  v_mul_f32_dpp v62, v24, v19 row_newbcast:0
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[66:67], v[106:107], v[62:63], v[66:67]
  v_pk_fma_f32 v[68:69], v[108:109], v[62:63], v[68:69]
  v_pk_fma_f32 v[74:75], v[114:115], v[62:63], v[74:75]
  v_pk_fma_f32 v[76:77], v[116:117], v[62:63], v[76:77]
  v_mul_f32_dpp v62, v24, v19 row_newbcast:1
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[82:83], v[122:123], v[62:63], v[82:83]
  v_pk_fma_f32 v[84:85], v[124:125], v[62:63], v[84:85]
  v_pk_fma_f32 v[90:91], v[130:131], v[62:63], v[90:91]
  v_pk_fma_f32 v[92:93], v[132:133], v[62:63], v[92:93]
  v_mul_f32_dpp v62, v24, v19 row_newbcast:2
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[98:99], v[138:139], v[62:63], v[98:99]
  v_pk_fma_f32 v[100:101], v[140:141], v[62:63], v[100:101]
  v_mul_f32_dpp v62, v24, v20 row_newbcast:0
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[70:71], v[110:111], v[62:63], v[70:71]
  v_pk_fma_f32 v[72:73], v[112:113], v[62:63], v[72:73]
  v_pk_fma_f32 v[78:79], v[118:119], v[62:63], v[78:79]
  v_pk_fma_f32 v[80:81], v[120:121], v[62:63], v[80:81]
  v_mul_f32_dpp v62, v24, v20 row_newbcast:1
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[86:87], v[126:127], v[62:63], v[86:87]
  v_pk_fma_f32 v[88:89], v[128:129], v[62:63], v[88:89]
  v_pk_fma_f32 v[94:95], v[134:135], v[62:63], v[94:95]
  v_pk_fma_f32 v[96:97], v[136:137], v[62:63], v[96:97]
  v_mul_f32_dpp v62, v24, v20 row_newbcast:2
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[102:103], v[142:143], v[62:63], v[102:103]
  v_pk_fma_f32 v[104:105], v[144:145], v[62:63], v[104:105]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[88:89], v[232:233], 0x0
  buffer_load_dwordx4 acc[8:11], v48, s[24:27], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[90:91], v[234:235], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[92:93], v[236:237], v[106:109]
  ds_read_b128 v[200:203], v2 offset:128
  ds_read_b32 v17, v3 offset:8832
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[94:95], v[238:239], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[88:89], v[248:249], 0x0
  buffer_load_dwordx4 acc[12:15], v48, s[24:27], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[90:91], v[250:251], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[92:93], v[252:253], v[110:113]
  ds_read_b128 v[204:207], v2 offset:192
  ds_read_b32 v18, v3 offset:9088
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[94:95], v[254:255], v[110:113]
  s_waitcnt vmcnt(17)
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[104:105], v[232:233], 0x0
  buffer_load_dwordx4 acc[24:27], v49, s[24:27], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[106:107], v[234:235], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[108:109], v[236:237], v[114:117]
  ds_read_b128 v[208:211], v2 offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[110:111], v[238:239], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[104:105], v[248:249], 0x0
  buffer_load_dwordx4 acc[28:31], v49, s[24:27], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[106:107], v[250:251], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[108:109], v[252:253], v[118:121]
  ds_read_b128 v[212:215], v2 offset:1088
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[110:111], v[254:255], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[120:121], v[232:233], 0x0
  buffer_load_dwordx4 acc[40:43], v50, s[24:27], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[122:123], v[234:235], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[124:125], v[236:237], v[122:125]
  ds_read_b128 v[216:219], v2 offset:1152
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[126:127], v[238:239], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[120:121], v[248:249], 0x0
  buffer_load_dwordx4 acc[44:47], v50, s[24:27], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[122:123], v[250:251], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[124:125], v[252:253], v[126:129]
  ds_read_b128 v[220:223], v2 offset:1216
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[126:127], v[254:255], v[126:129]
  s_waitcnt vmcnt(17)
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[136:137], v[232:233], 0x0
  buffer_load_dwordx4 acc[56:59], v51, s[24:27], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[138:139], v[234:235], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[140:141], v[236:237], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[142:143], v[238:239], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[136:137], v[248:249], 0x0
  buffer_load_dwordx4 acc[60:63], v51, s[24:27], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[138:139], v[250:251], v[134:137]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[140:141], v[252:253], v[134:137]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[142:143], v[254:255], v[134:137]
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[152:153], v[232:233], 0x0
  buffer_load_dwordx4 acc[72:75], v52, s[24:27], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[154:155], v[234:235], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[156:157], v[236:237], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[158:159], v[238:239], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[152:153], v[248:249], 0x0
  buffer_load_dwordx4 acc[76:79], v52, s[24:27], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[154:155], v[250:251], v[142:145]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[156:157], v[252:253], v[142:145]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[158:159], v[254:255], v[142:145]
  v_mul_f32_dpp v62, v24, v21 row_newbcast:4
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[66:67], v[106:107], v[62:63], v[66:67]
  v_pk_fma_f32 v[68:69], v[108:109], v[62:63], v[68:69]
  v_pk_fma_f32 v[74:75], v[114:115], v[62:63], v[74:75]
  v_pk_fma_f32 v[76:77], v[116:117], v[62:63], v[76:77]
  v_mul_f32_dpp v62, v24, v21 row_newbcast:5
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[82:83], v[122:123], v[62:63], v[82:83]
  v_pk_fma_f32 v[84:85], v[124:125], v[62:63], v[84:85]
  v_pk_fma_f32 v[90:91], v[130:131], v[62:63], v[90:91]
  v_pk_fma_f32 v[92:93], v[132:133], v[62:63], v[92:93]
  v_mul_f32_dpp v62, v24, v21 row_newbcast:6
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[98:99], v[138:139], v[62:63], v[98:99]
  v_pk_fma_f32 v[100:101], v[140:141], v[62:63], v[100:101]
  v_mul_f32_dpp v62, v24, v22 row_newbcast:4
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[70:71], v[110:111], v[62:63], v[70:71]
  v_pk_fma_f32 v[72:73], v[112:113], v[62:63], v[72:73]
  v_pk_fma_f32 v[78:79], v[118:119], v[62:63], v[78:79]
  v_pk_fma_f32 v[80:81], v[120:121], v[62:63], v[80:81]
  v_mul_f32_dpp v62, v24, v22 row_newbcast:5
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[86:87], v[126:127], v[62:63], v[86:87]
  v_pk_fma_f32 v[88:89], v[128:129], v[62:63], v[88:89]
  v_pk_fma_f32 v[94:95], v[134:135], v[62:63], v[94:95]
  v_pk_fma_f32 v[96:97], v[136:137], v[62:63], v[96:97]
  v_mul_f32_dpp v62, v24, v22 row_newbcast:6
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[102:103], v[142:143], v[62:63], v[102:103]
  v_pk_fma_f32 v[104:105], v[144:145], v[62:63], v[104:105]
  s_add_u32 s60, 0x200, s80
  s_cmp_lt_u32 s60, s81
  s_cselect_b32 s57, s57, 0x0
  s_cselect_b32 s3, s3, 0x0
  s_add_u32 s60, 0x200, s80
  s_cmp_lt_u32 s60, s81
  s_cselect_b32 s58, s58, 0x0
  s_add_u32 s20, s20, s57
  s_addc_u32 s21, s21, 0x0
  s_add_u32 s28, s28, s3
  s_addc_u32 s29, s29, 0x0
  s_add_u32 s24, s24, s58
  s_addc_u32 s25, s25, 0x0
  s_add_u32 s92, s92, s90
  s_addc_u32 s93, s93, 0x0
  s_addk_i32 s80, 256
  s_cmp_lt_i32 s80, s81
  s_cbranch_scc0 label_actv_pi1
  s_branch label_gemm0_pi1
  label_actv_pi1:
  s_mov_b32 s36, 0xffffffff
  s_mov_b32 s37, 0xffffffff
  s_mov_b64 s[60:61], 0x0
  s_cmp_lt_u32 s82, s66
  s_cselect_b64 s[20:21], s[36:37], s[60:61]
  s_cmp_lt_u32 s83, s66
  s_cselect_b64 s[22:23], s[36:37], s[60:61]
  s_cmp_lt_u32 s84, s66
  s_cselect_b64 s[24:25], s[36:37], s[60:61]
  s_cmp_lt_u32 s85, s66
  s_cselect_b64 s[26:27], s[36:37], s[60:61]
  s_cmp_lt_u32 s86, s66
  s_cselect_b64 s[28:29], s[36:37], s[60:61]
  s_cmp_lt_u32 s87, s66
  s_cselect_b64 s[30:31], s[36:37], s[60:61]
  s_cmp_lt_u32 s88, s66
  s_cselect_b64 s[32:33], s[36:37], s[60:61]
  s_cmp_lt_u32 s89, s66
  s_cselect_b64 s[34:35], s[36:37], s[60:61]
  s_waitcnt vmcnt(16)
  buffer_load_dwordx4 acc[0:3], v53, s[12:15], 0x0 offen
  v_mul_f32_e64 v62, neg(v146), s6
  v_mul_f32_e64 v63, neg(v147), s6
  v_mul_f32_e64 v64, neg(v148), s6
  v_mul_f32_e64 v65, neg(v149), s6
  v_exp_f32 v62, v62
  v_exp_f32 v63, v63
  v_exp_f32 v64, v64
  v_exp_f32 v65, v65
  buffer_load_dwordx4 acc[4:7], v54, s[12:15], 0x0 offen
  v_add_f32_sdwa v62, v62, 1.0
  v_add_f32_sdwa v63, v63, 1.0
  v_add_f32_sdwa v64, v64, 1.0
  v_add_f32_sdwa v65, v65, 1.0
  v_rcp_f32 v62, v62
  v_rcp_f32 v63, v63
  v_rcp_f32 v64, v64
  v_rcp_f32 v65, v65
  v_mul_f32 v146, v146, v62
  v_mul_f32 v147, v147, v63
  v_mul_f32 v148, v148, v64
  v_mul_f32 v149, v149, v65
  v_mul_f32 v146, v146, v66
  v_mul_f32 v147, v147, v67
  v_mul_f32 v148, v148, v68
  v_mul_f32 v149, v149, v69
  buffer_load_dwordx4 acc[8:11], v55, s[12:15], 0x0 offen
  v_mul_f32_e64 v62, neg(v150), s6
  v_mul_f32_e64 v63, neg(v151), s6
  v_mul_f32_e64 v64, neg(v152), s6
  v_mul_f32_e64 v65, neg(v153), s6
  v_exp_f32 v62, v62
  v_exp_f32 v63, v63
  v_exp_f32 v64, v64
  v_exp_f32 v65, v65
  buffer_load_dwordx4 acc[12:15], v56, s[12:15], 0x0 offen
  s_add_u32 s12, s12, s78
  s_addc_u32 s13, s13, 0x0
  v_add_f32_sdwa v62, v62, 1.0
  v_add_f32_sdwa v63, v63, 1.0
  v_add_f32_sdwa v64, v64, 1.0
  v_add_f32_sdwa v65, v65, 1.0
  v_rcp_f32 v62, v62
  v_rcp_f32 v63, v63
  v_rcp_f32 v64, v64
  v_rcp_f32 v65, v65
  v_mul_f32 v150, v150, v62
  v_mul_f32 v151, v151, v63
  v_mul_f32 v152, v152, v64
  v_mul_f32 v153, v153, v65
  v_mul_f32 v150, v150, v70
  v_mul_f32 v151, v151, v71
  v_mul_f32 v152, v152, v72
  v_mul_f32 v153, v153, v73
  s_waitcnt vmcnt(16)
  buffer_load_dwordx4 acc[16:19], v53, s[12:15], 0x0 offen
  v_mul_f32_e64 v62, neg(v154), s6
  v_mul_f32_e64 v63, neg(v155), s6
  v_mul_f32_e64 v64, neg(v156), s6
  v_mul_f32_e64 v65, neg(v157), s6
  v_exp_f32 v62, v62
  v_exp_f32 v63, v63
  v_exp_f32 v64, v64
  v_exp_f32 v65, v65
  buffer_load_dwordx4 acc[20:23], v54, s[12:15], 0x0 offen
  v_add_f32_sdwa v62, v62, 1.0
  v_add_f32_sdwa v63, v63, 1.0
  v_add_f32_sdwa v64, v64, 1.0
  v_add_f32_sdwa v65, v65, 1.0
  v_rcp_f32 v62, v62
  v_rcp_f32 v63, v63
  v_rcp_f32 v64, v64
  v_rcp_f32 v65, v65
  v_mul_f32 v154, v154, v62
  v_mul_f32 v155, v155, v63
  v_mul_f32 v156, v156, v64
  v_mul_f32 v157, v157, v65
  v_mul_f32 v154, v154, v74
  v_mul_f32 v155, v155, v75
  v_mul_f32 v156, v156, v76
  v_mul_f32 v157, v157, v77
  buffer_load_dwordx4 acc[24:27], v55, s[12:15], 0x0 offen
  v_mul_f32_e64 v62, neg(v158), s6
  v_mul_f32_e64 v63, neg(v159), s6
  v_mul_f32_e64 v64, neg(v160), s6
  v_mul_f32_e64 v65, neg(v161), s6
  v_exp_f32 v62, v62
  v_exp_f32 v63, v63
  v_exp_f32 v64, v64
  v_exp_f32 v65, v65
  buffer_load_dwordx4 acc[28:31], v56, s[12:15], 0x0 offen
  s_add_u32 s12, s12, s78
  s_addc_u32 s13, s13, 0x0
  v_add_f32_sdwa v62, v62, 1.0
  v_add_f32_sdwa v63, v63, 1.0
  v_add_f32_sdwa v64, v64, 1.0
  v_add_f32_sdwa v65, v65, 1.0
  v_rcp_f32 v62, v62
  v_rcp_f32 v63, v63
  v_rcp_f32 v64, v64
  v_rcp_f32 v65, v65
  v_mul_f32 v158, v158, v62
  v_mul_f32 v159, v159, v63
  v_mul_f32 v160, v160, v64
  v_mul_f32 v161, v161, v65
  v_mul_f32 v158, v158, v78
  v_mul_f32 v159, v159, v79
  v_mul_f32 v160, v160, v80
  v_mul_f32 v161, v161, v81
  s_waitcnt vmcnt(16)
  buffer_load_dwordx4 acc[32:35], v53, s[12:15], 0x0 offen
  v_mul_f32_e64 v62, neg(v162), s6
  v_mul_f32_e64 v63, neg(v163), s6
  v_mul_f32_e64 v64, neg(v164), s6
  v_mul_f32_e64 v65, neg(v165), s6
  v_exp_f32 v62, v62
  v_exp_f32 v63, v63
  v_exp_f32 v64, v64
  v_exp_f32 v65, v65
  buffer_load_dwordx4 acc[36:39], v54, s[12:15], 0x0 offen
  v_add_f32_sdwa v62, v62, 1.0
  v_add_f32_sdwa v63, v63, 1.0
  v_add_f32_sdwa v64, v64, 1.0
  v_add_f32_sdwa v65, v65, 1.0
  v_rcp_f32 v62, v62
  v_rcp_f32 v63, v63
  v_rcp_f32 v64, v64
  v_rcp_f32 v65, v65
  v_mul_f32 v162, v162, v62
  v_mul_f32 v163, v163, v63
  v_mul_f32 v164, v164, v64
  v_mul_f32 v165, v165, v65
  v_mul_f32 v162, v162, v82
  v_mul_f32 v163, v163, v83
  v_mul_f32 v164, v164, v84
  v_mul_f32 v165, v165, v85
  buffer_load_dwordx4 acc[40:43], v55, s[12:15], 0x0 offen
  v_mul_f32_e64 v62, neg(v166), s6
  v_mul_f32_e64 v63, neg(v167), s6
  v_mul_f32_e64 v64, neg(v168), s6
  v_mul_f32_e64 v65, neg(v169), s6
  v_exp_f32 v62, v62
  v_exp_f32 v63, v63
  v_exp_f32 v64, v64
  v_exp_f32 v65, v65
  buffer_load_dwordx4 acc[44:47], v56, s[12:15], 0x0 offen
  s_add_u32 s12, s12, s78
  s_addc_u32 s13, s13, 0x0
  v_add_f32_sdwa v62, v62, 1.0
  v_add_f32_sdwa v63, v63, 1.0
  v_add_f32_sdwa v64, v64, 1.0
  v_add_f32_sdwa v65, v65, 1.0
  v_rcp_f32 v62, v62
  v_rcp_f32 v63, v63
  v_rcp_f32 v64, v64
  v_rcp_f32 v65, v65
  v_mul_f32 v166, v166, v62
  v_mul_f32 v167, v167, v63
  v_mul_f32 v168, v168, v64
  v_mul_f32 v169, v169, v65
  v_mul_f32 v166, v166, v86
  v_mul_f32 v167, v167, v87
  v_mul_f32 v168, v168, v88
  v_mul_f32 v169, v169, v89
  s_waitcnt vmcnt(16)
  buffer_load_dwordx4 acc[48:51], v53, s[12:15], 0x0 offen
  v_mul_f32_e64 v62, neg(v170), s6
  v_mul_f32_e64 v63, neg(v171), s6
  v_mul_f32_e64 v64, neg(v172), s6
  v_mul_f32_e64 v65, neg(v173), s6
  v_exp_f32 v62, v62
  v_exp_f32 v63, v63
  v_exp_f32 v64, v64
  v_exp_f32 v65, v65
  buffer_load_dwordx4 acc[52:55], v54, s[12:15], 0x0 offen
  v_add_f32_sdwa v62, v62, 1.0
  v_add_f32_sdwa v63, v63, 1.0
  v_add_f32_sdwa v64, v64, 1.0
  v_add_f32_sdwa v65, v65, 1.0
  v_rcp_f32 v62, v62
  v_rcp_f32 v63, v63
  v_rcp_f32 v64, v64
  v_rcp_f32 v65, v65
  v_mul_f32 v170, v170, v62
  v_mul_f32 v171, v171, v63
  v_mul_f32 v172, v172, v64
  v_mul_f32 v173, v173, v65
  v_mul_f32 v170, v170, v90
  v_mul_f32 v171, v171, v91
  v_mul_f32 v172, v172, v92
  v_mul_f32 v173, v173, v93
  buffer_load_dwordx4 acc[56:59], v55, s[12:15], 0x0 offen
  v_mul_f32_e64 v62, neg(v174), s6
  v_mul_f32_e64 v63, neg(v175), s6
  v_mul_f32_e64 v64, neg(v176), s6
  v_mul_f32_e64 v65, neg(v177), s6
  v_exp_f32 v62, v62
  v_exp_f32 v63, v63
  v_exp_f32 v64, v64
  v_exp_f32 v65, v65
  buffer_load_dwordx4 acc[60:63], v56, s[12:15], 0x0 offen
  s_add_u32 s12, s12, s78
  s_addc_u32 s13, s13, 0x0
  v_add_f32_sdwa v62, v62, 1.0
  v_add_f32_sdwa v63, v63, 1.0
  v_add_f32_sdwa v64, v64, 1.0
  v_add_f32_sdwa v65, v65, 1.0
  v_rcp_f32 v62, v62
  v_rcp_f32 v63, v63
  v_rcp_f32 v64, v64
  v_rcp_f32 v65, v65
  v_mul_f32 v174, v174, v62
  v_mul_f32 v175, v175, v63
  v_mul_f32 v176, v176, v64
  v_mul_f32 v177, v177, v65
  v_mul_f32 v174, v174, v94
  v_mul_f32 v175, v175, v95
  v_mul_f32 v176, v176, v96
  v_mul_f32 v177, v177, v97
  s_waitcnt vmcnt(16)
  buffer_load_dwordx4 acc[64:67], v53, s[12:15], 0x0 offen
  v_mul_f32_e64 v62, neg(v178), s6
  v_mul_f32_e64 v63, neg(v179), s6
  v_mul_f32_e64 v64, neg(v180), s6
  v_mul_f32_e64 v65, neg(v181), s6
  v_exp_f32 v62, v62
  v_exp_f32 v63, v63
  v_exp_f32 v64, v64
  v_exp_f32 v65, v65
  buffer_load_dwordx4 acc[68:71], v54, s[12:15], 0x0 offen
  v_add_f32_sdwa v62, v62, 1.0
  v_add_f32_sdwa v63, v63, 1.0
  v_add_f32_sdwa v64, v64, 1.0
  v_add_f32_sdwa v65, v65, 1.0
  v_rcp_f32 v62, v62
  v_rcp_f32 v63, v63
  v_rcp_f32 v64, v64
  v_rcp_f32 v65, v65
  v_mul_f32 v178, v178, v62
  v_mul_f32 v179, v179, v63
  v_mul_f32 v180, v180, v64
  v_mul_f32 v181, v181, v65
  v_mul_f32 v178, v178, v98
  v_mul_f32 v179, v179, v99
  v_mul_f32 v180, v180, v100
  v_mul_f32 v181, v181, v101
  buffer_load_dwordx4 acc[72:75], v55, s[12:15], 0x0 offen
  v_mul_f32_e64 v62, neg(v182), s6
  v_mul_f32_e64 v63, neg(v183), s6
  v_mul_f32_e64 v64, neg(v184), s6
  v_mul_f32_e64 v65, neg(v185), s6
  v_exp_f32 v62, v62
  v_exp_f32 v63, v63
  v_exp_f32 v64, v64
  v_exp_f32 v65, v65
  buffer_load_dwordx4 acc[76:79], v56, s[12:15], 0x0 offen
  v_add_f32_sdwa v62, v62, 1.0
  v_add_f32_sdwa v63, v63, 1.0
  v_add_f32_sdwa v64, v64, 1.0
  v_add_f32_sdwa v65, v65, 1.0
  v_rcp_f32 v62, v62
  v_rcp_f32 v63, v63
  v_rcp_f32 v64, v64
  v_rcp_f32 v65, v65
  v_mul_f32 v182, v182, v62
  v_mul_f32 v183, v183, v63
  v_mul_f32 v184, v184, v64
  v_mul_f32 v185, v185, v65
  v_mul_f32 v182, v182, v102
  v_mul_f32 v183, v183, v103
  v_mul_f32 v184, v184, v104
  v_mul_f32 v185, v185, v105
  v_lshlrev_b32 v62, 0x2, v0
  s_mul_i32 s60, s82, s71
  v_add_u32_e64 v82, v62, s60
  v_mov_b32 v83, 0x0
  s_mul_i32 s60, s83, s71
  v_add_u32_e64 v84, v62, s60
  v_mov_b32 v85, 0x0
  s_mul_i32 s60, s84, s71
  v_add_u32_e64 v86, v62, s60
  v_mov_b32 v87, 0x0
  s_mul_i32 s60, s85, s71
  v_add_u32_e64 v88, v62, s60
  v_mov_b32 v89, 0x0
  s_mul_i32 s60, s86, s71
  v_add_u32_e64 v90, v62, s60
  v_mov_b32 v91, 0x0
  s_mul_i32 s60, s87, s71
  v_add_u32_e64 v92, v62, s60
  v_mov_b32 v93, 0x0
  s_mul_i32 s60, s88, s71
  v_add_u32_e64 v94, v62, s60
  v_mov_b32 v95, 0x0
  s_mul_i32 s60, s89, s71
  v_add_u32_e64 v96, v62, s60
  v_mov_b32 v97, 0x0
  buffer_load_dword v23, v6, s[16:19], 0x0 offen
  v_mov_b32 v28, 0x358637bd
  v_mov_b32 v29, 0x358637bd
  v_max3_f32 v28, abs(v146), abs(v147), v28
  v_max3_f32 v28, abs(v148), abs(v149), v28
  v_max3_f32 v29, abs(v150), abs(v151), v29
  v_max3_f32 v29, abs(v152), abs(v153), v29
  v_max3_f32 v28, abs(v154), abs(v155), v28
  v_max3_f32 v28, abs(v156), abs(v157), v28
  v_max3_f32 v29, abs(v158), abs(v159), v29
  v_max3_f32 v29, abs(v160), abs(v161), v29
  v_lshlrev_b32 v62, 0x3, v0
  s_mul_i32 s60, 0x200, s7
  v_add_u32 v62, s60, v62
  ds_write_b64 v62, v[28:29] offset:18688
  s_waitcnt lgkmcnt(0)
  s_barrier
  v_and_b32 v62, 0xf, v0
  v_lshlrev_b32 v62, 0x3, v62
  ds_read_b64 v[98:99], v62 offset:18688
  ds_read_b64 v[100:101], v62 offset:18816
  ds_read_b64 v[102:103], v62 offset:18944
  ds_read_b64 v[104:105], v62 offset:19072
  ds_read_b64 v[106:107], v62 offset:19200
  ds_read_b64 v[108:109], v62 offset:19328
  ds_read_b64 v[110:111], v62 offset:19456
  ds_read_b64 v[112:113], v62 offset:19584
  ds_read_b64 v[114:115], v62 offset:19712
  ds_read_b64 v[116:117], v62 offset:19840
  ds_read_b64 v[118:119], v62 offset:19968
  ds_read_b64 v[120:121], v62 offset:20096
  ds_read_b64 v[122:123], v62 offset:20224
  ds_read_b64 v[124:125], v62 offset:20352
  ds_read_b64 v[126:127], v62 offset:20480
  ds_read_b64 v[128:129], v62 offset:20608
  s_waitcnt lgkmcnt(0)
  v_max3_f32 v28, abs(v98), abs(v100), v28
  v_max3_f32 v29, abs(v99), abs(v101), v29
  v_max3_f32 v28, abs(v102), abs(v104), v28
  v_max3_f32 v29, abs(v103), abs(v105), v29
  v_max3_f32 v28, abs(v106), abs(v108), v28
  v_max3_f32 v29, abs(v107), abs(v109), v29
  v_max3_f32 v28, abs(v110), abs(v112), v28
  v_max3_f32 v29, abs(v111), abs(v113), v29
  v_max3_f32 v28, abs(v114), abs(v116), v28
  v_max3_f32 v29, abs(v115), abs(v117), v29
  v_max3_f32 v28, abs(v118), abs(v120), v28
  v_max3_f32 v29, abs(v119), abs(v121), v29
  v_max3_f32 v28, abs(v122), abs(v124), v28
  v_max3_f32 v29, abs(v123), abs(v125), v29
  v_max3_f32 v28, abs(v126), abs(v128), v28
  v_max3_f32 v29, abs(v127), abs(v129), v29
  v_rcp_f32 v28, v28
  v_rcp_f32 v29, v29
  v_mov_b32 v62, 0x43700000
  v_mul_f32 v28, v62, v28
  v_mul_f32 v29, v62, v29
  v_mul_f32 v146, v28, v146
  v_mul_f32 v147, v28, v147
  v_mul_f32 v148, v28, v148
  v_mul_f32 v149, v28, v149
  v_cvt_pk_fp8_f32 v146, v146, v147 op_sel:[0, 0, 0]
  v_cvt_pk_fp8_f32 v146, v148, v149 op_sel:[0, 0, 1]
  v_mul_f32 v150, v29, v150
  v_mul_f32 v151, v29, v151
  v_mul_f32 v152, v29, v152
  v_mul_f32 v153, v29, v153
  v_cvt_pk_fp8_f32 v147, v150, v151 op_sel:[0, 0, 0]
  v_cvt_pk_fp8_f32 v147, v152, v153 op_sel:[0, 0, 1]
  v_mul_f32 v154, v28, v154
  v_mul_f32 v155, v28, v155
  v_mul_f32 v156, v28, v156
  v_mul_f32 v157, v28, v157
  v_cvt_pk_fp8_f32 v148, v154, v155 op_sel:[0, 0, 0]
  v_cvt_pk_fp8_f32 v148, v156, v157 op_sel:[0, 0, 1]
  v_mul_f32 v158, v29, v158
  v_mul_f32 v159, v29, v159
  v_mul_f32 v160, v29, v160
  v_mul_f32 v161, v29, v161
  v_cvt_pk_fp8_f32 v149, v158, v159 op_sel:[0, 0, 0]
  v_cvt_pk_fp8_f32 v149, v160, v161 op_sel:[0, 0, 1]
  v_rcp_f32 v34, v28
  v_rcp_f32 v35, v29
  v_mov_b32 v30, 0x358637bd
  v_mov_b32 v31, 0x358637bd
  v_max3_f32 v30, abs(v162), abs(v163), v30
  v_max3_f32 v30, abs(v164), abs(v165), v30
  v_max3_f32 v31, abs(v166), abs(v167), v31
  v_max3_f32 v31, abs(v168), abs(v169), v31
  v_max3_f32 v30, abs(v170), abs(v171), v30
  v_max3_f32 v30, abs(v172), abs(v173), v30
  v_max3_f32 v31, abs(v174), abs(v175), v31
  v_max3_f32 v31, abs(v176), abs(v177), v31
  v_lshlrev_b32 v62, 0x3, v0
  s_mul_i32 s60, 0x200, s7
  v_add_u32 v62, s60, v62
  ds_write_b64 v62, v[30:31] offset:18688
  s_waitcnt lgkmcnt(0)
  s_barrier
  v_and_b32 v62, 0xf, v0
  v_lshlrev_b32 v62, 0x3, v62
  ds_read_b64 v[98:99], v62 offset:18688
  ds_read_b64 v[100:101], v62 offset:18816
  ds_read_b64 v[102:103], v62 offset:18944
  ds_read_b64 v[104:105], v62 offset:19072
  ds_read_b64 v[106:107], v62 offset:19200
  ds_read_b64 v[108:109], v62 offset:19328
  ds_read_b64 v[110:111], v62 offset:19456
  ds_read_b64 v[112:113], v62 offset:19584
  ds_read_b64 v[114:115], v62 offset:19712
  ds_read_b64 v[116:117], v62 offset:19840
  ds_read_b64 v[118:119], v62 offset:19968
  ds_read_b64 v[120:121], v62 offset:20096
  ds_read_b64 v[122:123], v62 offset:20224
  ds_read_b64 v[124:125], v62 offset:20352
  ds_read_b64 v[126:127], v62 offset:20480
  ds_read_b64 v[128:129], v62 offset:20608
  s_waitcnt lgkmcnt(0)
  v_max3_f32 v30, abs(v98), abs(v100), v30
  v_max3_f32 v31, abs(v99), abs(v101), v31
  v_max3_f32 v30, abs(v102), abs(v104), v30
  v_max3_f32 v31, abs(v103), abs(v105), v31
  v_max3_f32 v30, abs(v106), abs(v108), v30
  v_max3_f32 v31, abs(v107), abs(v109), v31
  v_max3_f32 v30, abs(v110), abs(v112), v30
  v_max3_f32 v31, abs(v111), abs(v113), v31
  v_max3_f32 v30, abs(v114), abs(v116), v30
  v_max3_f32 v31, abs(v115), abs(v117), v31
  v_max3_f32 v30, abs(v118), abs(v120), v30
  v_max3_f32 v31, abs(v119), abs(v121), v31
  v_max3_f32 v30, abs(v122), abs(v124), v30
  v_max3_f32 v31, abs(v123), abs(v125), v31
  v_max3_f32 v30, abs(v126), abs(v128), v30
  v_max3_f32 v31, abs(v127), abs(v129), v31
  v_rcp_f32 v30, v30
  v_rcp_f32 v31, v31
  v_mov_b32 v62, 0x43700000
  v_mul_f32 v30, v62, v30
  v_mul_f32 v31, v62, v31
  v_mul_f32 v162, v30, v162
  v_mul_f32 v163, v30, v163
  v_mul_f32 v164, v30, v164
  v_mul_f32 v165, v30, v165
  v_cvt_pk_fp8_f32 v150, v162, v163 op_sel:[0, 0, 0]
  v_cvt_pk_fp8_f32 v150, v164, v165 op_sel:[0, 0, 1]
  v_mul_f32 v166, v31, v166
  v_mul_f32 v167, v31, v167
  v_mul_f32 v168, v31, v168
  v_mul_f32 v169, v31, v169
  v_cvt_pk_fp8_f32 v151, v166, v167 op_sel:[0, 0, 0]
  v_cvt_pk_fp8_f32 v151, v168, v169 op_sel:[0, 0, 1]
  v_mul_f32 v170, v30, v170
  v_mul_f32 v171, v30, v171
  v_mul_f32 v172, v30, v172
  v_mul_f32 v173, v30, v173
  v_cvt_pk_fp8_f32 v152, v170, v171 op_sel:[0, 0, 0]
  v_cvt_pk_fp8_f32 v152, v172, v173 op_sel:[0, 0, 1]
  v_mul_f32 v174, v31, v174
  v_mul_f32 v175, v31, v175
  v_mul_f32 v176, v31, v176
  v_mul_f32 v177, v31, v177
  v_cvt_pk_fp8_f32 v153, v174, v175 op_sel:[0, 0, 0]
  v_cvt_pk_fp8_f32 v153, v176, v177 op_sel:[0, 0, 1]
  v_rcp_f32 v36, v30
  v_rcp_f32 v37, v31
  v_mov_b32 v32, 0x358637bd
  v_mov_b32 v33, 0x358637bd
  v_max3_f32 v32, abs(v178), abs(v179), v32
  v_max3_f32 v32, abs(v180), abs(v181), v32
  v_max3_f32 v33, abs(v182), abs(v183), v33
  v_max3_f32 v33, abs(v184), abs(v185), v33
  v_lshlrev_b32 v62, 0x3, v0
  s_mul_i32 s60, 0x200, s7
  v_add_u32 v62, s60, v62
  ds_write_b64 v62, v[32:33] offset:18688
  s_waitcnt lgkmcnt(0)
  s_barrier
  v_and_b32 v62, 0xf, v0
  v_lshlrev_b32 v62, 0x3, v62
  ds_read_b64 v[98:99], v62 offset:18688
  ds_read_b64 v[100:101], v62 offset:18816
  ds_read_b64 v[102:103], v62 offset:18944
  ds_read_b64 v[104:105], v62 offset:19072
  ds_read_b64 v[106:107], v62 offset:19200
  ds_read_b64 v[108:109], v62 offset:19328
  ds_read_b64 v[110:111], v62 offset:19456
  ds_read_b64 v[112:113], v62 offset:19584
  ds_read_b64 v[114:115], v62 offset:19712
  ds_read_b64 v[116:117], v62 offset:19840
  ds_read_b64 v[118:119], v62 offset:19968
  ds_read_b64 v[120:121], v62 offset:20096
  ds_read_b64 v[122:123], v62 offset:20224
  ds_read_b64 v[124:125], v62 offset:20352
  ds_read_b64 v[126:127], v62 offset:20480
  ds_read_b64 v[128:129], v62 offset:20608
  s_waitcnt lgkmcnt(0)
  v_max3_f32 v32, abs(v98), abs(v100), v32
  v_max3_f32 v33, abs(v99), abs(v101), v33
  v_max3_f32 v32, abs(v102), abs(v104), v32
  v_max3_f32 v33, abs(v103), abs(v105), v33
  v_max3_f32 v32, abs(v106), abs(v108), v32
  v_max3_f32 v33, abs(v107), abs(v109), v33
  v_max3_f32 v32, abs(v110), abs(v112), v32
  v_max3_f32 v33, abs(v111), abs(v113), v33
  v_max3_f32 v32, abs(v114), abs(v116), v32
  v_max3_f32 v33, abs(v115), abs(v117), v33
  v_max3_f32 v32, abs(v118), abs(v120), v32
  v_max3_f32 v33, abs(v119), abs(v121), v33
  v_max3_f32 v32, abs(v122), abs(v124), v32
  v_max3_f32 v33, abs(v123), abs(v125), v33
  v_max3_f32 v32, abs(v126), abs(v128), v32
  v_max3_f32 v33, abs(v127), abs(v129), v33
  v_rcp_f32 v32, v32
  v_rcp_f32 v33, v33
  v_mov_b32 v62, 0x43700000
  v_mul_f32 v32, v62, v32
  v_mul_f32 v33, v62, v33
  v_mul_f32 v178, v32, v178
  v_mul_f32 v179, v32, v179
  v_mul_f32 v180, v32, v180
  v_mul_f32 v181, v32, v181
  v_cvt_pk_fp8_f32 v154, v178, v179 op_sel:[0, 0, 0]
  v_cvt_pk_fp8_f32 v154, v180, v181 op_sel:[0, 0, 1]
  v_mul_f32 v182, v33, v182
  v_mul_f32 v183, v33, v183
  v_mul_f32 v184, v33, v184
  v_mul_f32 v185, v33, v185
  v_cvt_pk_fp8_f32 v155, v182, v183 op_sel:[0, 0, 0]
  v_cvt_pk_fp8_f32 v155, v184, v185 op_sel:[0, 0, 1]
  v_rcp_f32 v38, v32
  v_rcp_f32 v39, v33
  v_lshrrev_b32 v62, 0x5, v0
  v_lshlrev_b32 v63, 0x5, v62
  v_and_b32 v62, 0x1f, v0
  v_lshrrev_b32 v64, 0x4, v62
  v_add_u32 v63, v64, v63
  v_and_b32 v62, 0xf, v0
  v_lshlrev_b32 v62, 0x1, v62
  v_add_u32 v63, v62, v63
  v_lshlrev_b32 v62, 0x2, v63
  s_mul_i32 s60, 0x100, s7
  v_add_u32_e64 v62, v62, s60
  ds_write_b32 v62, v146 offset:20736
  ds_write_b32 v62, v147 offset:25856
  ds_write_b32 v62, v148 offset:21760
  ds_write_b32 v62, v149 offset:26880
  ds_write_b32 v62, v150 offset:22784
  ds_write_b32 v62, v151 offset:27904
  ds_write_b32 v62, v152 offset:23808
  ds_write_b32 v62, v153 offset:28928
  ds_write_b32 v62, v154 offset:24832
  ds_write_b32 v62, v155 offset:29952
  s_waitcnt lgkmcnt(0)
  s_barrier
  v_lshrrev_b32 v62, 0x4, v0
  v_lshlrev_b32 v63, 0x6, v62
  v_and_b32 v62, 0xf, v0
  v_lshlrev_b32 v62, 0x1, v62
  v_add_u32 v63, v62, v63
  v_lshlrev_b32 v62, 0x2, v63
  ds_read_b64 v[146:147], v62 offset:20736
  ds_read_b64 v[148:149], v62 offset:20864
  ds_read_b64 v[150:151], v62 offset:21760
  ds_read_b64 v[152:153], v62 offset:21888
  ds_read_b64 v[154:155], v62 offset:22784
  ds_read_b64 v[156:157], v62 offset:22912
  ds_read_b64 v[158:159], v62 offset:23808
  ds_read_b64 v[160:161], v62 offset:23936
  ds_read_b64 v[162:163], v62 offset:24832
  ds_read_b64 v[164:165], v62 offset:24960
  ds_read_b64 v[166:167], v62 offset:25856
  ds_read_b64 v[168:169], v62 offset:25984
  ds_read_b64 v[170:171], v62 offset:26880
  ds_read_b64 v[172:173], v62 offset:27008
  ds_read_b64 v[174:175], v62 offset:27904
  ds_read_b64 v[176:177], v62 offset:28032
  ds_read_b64 v[178:179], v62 offset:28928
  ds_read_b64 v[180:181], v62 offset:29056
  ds_read_b64 v[182:183], v62 offset:29952
  ds_read_b64 v[184:185], v62 offset:30080
  s_add_u32 s12, s12, s56
  s_addc_u32 s13, s13, 0x0
  s_add_u32 s16, s16, s79
  s_addc_u32 s17, s17, 0x0
  s_waitcnt lgkmcnt(0)
  s_barrier
  v_mov_b32 v192, 0x0
  v_mov_b32 v224, 0x0
  v_mov_b32 v193, 0x0
  v_mov_b32 v225, 0x0
  v_mov_b32 v194, 0x0
  v_mov_b32 v226, 0x0
  v_mov_b32 v195, 0x0
  v_mov_b32 v227, 0x0
  v_mov_b32 v196, 0x0
  v_mov_b32 v228, 0x0
  v_mov_b32 v197, 0x0
  v_mov_b32 v229, 0x0
  v_mov_b32 v198, 0x0
  v_mov_b32 v230, 0x0
  v_mov_b32 v199, 0x0
  v_mov_b32 v231, 0x0
  v_mov_b32 v200, 0x0
  v_mov_b32 v232, 0x0
  v_mov_b32 v201, 0x0
  v_mov_b32 v233, 0x0
  v_mov_b32 v202, 0x0
  v_mov_b32 v234, 0x0
  v_mov_b32 v203, 0x0
  v_mov_b32 v235, 0x0
  v_mov_b32 v204, 0x0
  v_mov_b32 v236, 0x0
  v_mov_b32 v205, 0x0
  v_mov_b32 v237, 0x0
  v_mov_b32 v206, 0x0
  v_mov_b32 v238, 0x0
  v_mov_b32 v207, 0x0
  v_mov_b32 v239, 0x0
  ds_write_b64 v4, v[192:193] offset:20736
  ds_write_b64 v4, v[194:195] offset:29440
  ds_write_b64 v4, v[196:197] offset:22912
  ds_write_b64 v4, v[198:199] offset:31616
  ds_write_b64 v4, v[200:201] offset:25088
  ds_write_b64 v4, v[202:203] offset:33792
  ds_write_b64 v4, v[204:205] offset:27264
  ds_write_b64 v4, v[206:207] offset:35968
  s_mov_b32 s80, 0x0
  s_waitcnt vmcnt(0) & expcnt(0) & lgkmcnt(0)
  label_gemm2_pi1:
  s_waitcnt vmcnt(32) & lgkmcnt(0)
  s_barrier
  v_mfma_f32_16x16x32_fp8_fp8 v[192:195], acc[0:1], v[146:147], 0x0
  buffer_load_dwordx4 acc[80:83], v53, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[192:195], acc[2:3], v[148:149], v[192:195]
  ds_read_b32 v66, v5 offset:20736
  ds_read_b32 v67, v5 offset:25088
  v_mfma_f32_16x16x32_fp8_fp8 v[196:199], acc[0:1], v[166:167], 0x0
  buffer_load_dword v24, v6, s[16:19], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[196:199], acc[2:3], v[168:169], v[196:199]
  ds_read_b32 v68, v5 offset:20768
  ds_read_b32 v69, v5 offset:25120
  v_mfma_f32_16x16x32_fp8_fp8 v[200:203], acc[4:5], v[146:147], 0x0
  buffer_load_dwordx4 acc[84:87], v54, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[200:203], acc[6:7], v[148:149], v[200:203]
  ds_read_b32 v70, v5 offset:20800
  ds_read_b32 v71, v5 offset:25152
  v_mfma_f32_16x16x32_fp8_fp8 v[204:207], acc[4:5], v[166:167], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[204:207], acc[6:7], v[168:169], v[204:207]
  ds_read_b32 v72, v5 offset:20832
  ds_read_b32 v73, v5 offset:25184
  v_mfma_f32_16x16x32_fp8_fp8 v[208:211], acc[8:9], v[146:147], 0x0
  buffer_load_dwordx4 acc[88:91], v55, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[208:211], acc[10:11], v[148:149], v[208:211]
  ds_read_b32 v74, v5 offset:29440
  ds_read_b32 v75, v5 offset:33792
  v_mfma_f32_16x16x32_fp8_fp8 v[212:215], acc[8:9], v[166:167], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[212:215], acc[10:11], v[168:169], v[212:215]
  ds_read_b32 v76, v5 offset:29472
  ds_read_b32 v77, v5 offset:33824
  v_mfma_f32_16x16x32_fp8_fp8 v[216:219], acc[12:13], v[146:147], 0x0
  buffer_load_dwordx4 acc[92:95], v56, s[12:15], 0x0 offen
  s_add_u32 s12, s12, s78
  s_addc_u32 s13, s13, 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[216:219], acc[14:15], v[148:149], v[216:219]
  ds_read_b32 v78, v5 offset:29504
  ds_read_b32 v79, v5 offset:33856
  v_mfma_f32_16x16x32_fp8_fp8 v[220:223], acc[12:13], v[166:167], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[220:223], acc[14:15], v[168:169], v[220:223]
  ds_read_b32 v80, v5 offset:29536
  ds_read_b32 v81, v5 offset:33888
  s_waitcnt vmcnt(33)
  v_mfma_f32_16x16x32_fp8_fp8 v[192:195], acc[16:17], v[150:151], v[192:195]
  buffer_load_dwordx4 acc[96:99], v53, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[192:195], acc[18:19], v[152:153], v[192:195]
  v_mfma_f32_16x16x32_fp8_fp8 v[196:199], acc[16:17], v[170:171], v[196:199]
  v_mfma_f32_16x16x32_fp8_fp8 v[196:199], acc[18:19], v[172:173], v[196:199]
  v_mfma_f32_16x16x32_fp8_fp8 v[200:203], acc[20:21], v[150:151], v[200:203]
  buffer_load_dwordx4 acc[100:103], v54, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[200:203], acc[22:23], v[152:153], v[200:203]
  v_mfma_f32_16x16x32_fp8_fp8 v[204:207], acc[20:21], v[170:171], v[204:207]
  v_mfma_f32_16x16x32_fp8_fp8 v[204:207], acc[22:23], v[172:173], v[204:207]
  v_mfma_f32_16x16x32_fp8_fp8 v[208:211], acc[24:25], v[150:151], v[208:211]
  buffer_load_dwordx4 acc[104:107], v55, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[208:211], acc[26:27], v[152:153], v[208:211]
  v_mfma_f32_16x16x32_fp8_fp8 v[212:215], acc[24:25], v[170:171], v[212:215]
  v_mfma_f32_16x16x32_fp8_fp8 v[212:215], acc[26:27], v[172:173], v[212:215]
  v_mfma_f32_16x16x32_fp8_fp8 v[216:219], acc[28:29], v[150:151], v[216:219]
  buffer_load_dwordx4 acc[108:111], v56, s[12:15], 0x0 offen
  s_add_u32 s12, s12, s78
  s_addc_u32 s13, s13, 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[216:219], acc[30:31], v[152:153], v[216:219]
  v_mfma_f32_16x16x32_fp8_fp8 v[220:223], acc[28:29], v[170:171], v[220:223]
  v_mfma_f32_16x16x32_fp8_fp8 v[220:223], acc[30:31], v[172:173], v[220:223]
  v_mul_f32_dpp v62, v23, v34 row_newbcast:0
  v_mov_b32 v63, v62
  v_pk_mul_f32 v[192:193], v[62:63], v[192:193]
  v_pk_mul_f32 v[194:195], v[62:63], v[194:195]
  v_pk_mul_f32 v[200:201], v[62:63], v[200:201]
  v_pk_mul_f32 v[202:203], v[62:63], v[202:203]
  v_mul_f32_dpp v62, v23, v34 row_newbcast:1
  v_mov_b32 v63, v62
  v_pk_mul_f32 v[208:209], v[62:63], v[208:209]
  v_pk_mul_f32 v[210:211], v[62:63], v[210:211]
  v_pk_mul_f32 v[216:217], v[62:63], v[216:217]
  v_pk_mul_f32 v[218:219], v[62:63], v[218:219]
  v_mul_f32_dpp v62, v23, v35 row_newbcast:0
  v_mov_b32 v63, v62
  v_pk_mul_f32 v[196:197], v[62:63], v[196:197]
  v_pk_mul_f32 v[198:199], v[62:63], v[198:199]
  v_pk_mul_f32 v[204:205], v[62:63], v[204:205]
  v_pk_mul_f32 v[206:207], v[62:63], v[206:207]
  v_mul_f32_dpp v62, v23, v35 row_newbcast:1
  v_mov_b32 v63, v62
  v_pk_mul_f32 v[212:213], v[62:63], v[212:213]
  v_pk_mul_f32 v[214:215], v[62:63], v[214:215]
  v_pk_mul_f32 v[220:221], v[62:63], v[220:221]
  v_pk_mul_f32 v[222:223], v[62:63], v[222:223]
  s_waitcnt vmcnt(33)
  v_mfma_f32_16x16x32_fp8_fp8 v[98:101], acc[32:33], v[154:155], 0x0
  buffer_load_dwordx4 acc[112:115], v53, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[98:101], acc[34:35], v[156:157], v[98:101]
  ds_write_b64 v4, v[224:225] offset:38144
  v_mfma_f32_16x16x32_fp8_fp8 v[102:105], acc[32:33], v[174:175], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[102:105], acc[34:35], v[176:177], v[102:105]
  ds_write_b64 v4, v[226:227] offset:46848
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[36:37], v[154:155], 0x0
  buffer_load_dwordx4 acc[116:119], v54, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[38:39], v[156:157], v[106:109]
  ds_write_b64 v4, v[228:229] offset:40320
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[36:37], v[174:175], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[38:39], v[176:177], v[110:113]
  ds_write_b64 v4, v[230:231] offset:49024
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[40:41], v[154:155], 0x0
  buffer_load_dwordx4 acc[120:123], v55, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[42:43], v[156:157], v[114:117]
  ds_write_b64 v4, v[232:233] offset:42496
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[40:41], v[174:175], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[42:43], v[176:177], v[118:121]
  ds_write_b64 v4, v[234:235] offset:51200
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[44:45], v[154:155], 0x0
  buffer_load_dwordx4 acc[124:127], v56, s[12:15], 0x0 offen
  s_add_u32 s12, s12, s78
  s_addc_u32 s13, s13, 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[46:47], v[156:157], v[122:125]
  ds_write_b64 v4, v[236:237] offset:44672
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[44:45], v[174:175], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[46:47], v[176:177], v[126:129]
  ds_write_b64 v4, v[238:239] offset:53376
  s_waitcnt vmcnt(33)
  v_mfma_f32_16x16x32_fp8_fp8 v[98:101], acc[48:49], v[158:159], v[98:101]
  buffer_load_dwordx4 acc[128:131], v53, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[98:101], acc[50:51], v[160:161], v[98:101]
  v_mfma_f32_16x16x32_fp8_fp8 v[102:105], acc[48:49], v[178:179], v[102:105]
  v_mfma_f32_16x16x32_fp8_fp8 v[102:105], acc[50:51], v[180:181], v[102:105]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[52:53], v[158:159], v[106:109]
  buffer_load_dwordx4 acc[132:135], v54, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[54:55], v[160:161], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[52:53], v[178:179], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[54:55], v[180:181], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[56:57], v[158:159], v[114:117]
  buffer_load_dwordx4 acc[136:139], v55, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[58:59], v[160:161], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[56:57], v[178:179], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[58:59], v[180:181], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[60:61], v[158:159], v[122:125]
  buffer_load_dwordx4 acc[140:143], v56, s[12:15], 0x0 offen
  s_add_u32 s12, s12, s78
  s_addc_u32 s13, s13, 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[62:63], v[160:161], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[60:61], v[178:179], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[62:63], v[180:181], v[126:129]
  v_mul_f32_dpp v62, v23, v36 row_newbcast:2
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[192:193], v[98:99], v[62:63], v[192:193]
  v_pk_fma_f32 v[194:195], v[100:101], v[62:63], v[194:195]
  v_pk_fma_f32 v[200:201], v[106:107], v[62:63], v[200:201]
  v_pk_fma_f32 v[202:203], v[108:109], v[62:63], v[202:203]
  v_mul_f32_dpp v62, v23, v36 row_newbcast:3
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[208:209], v[114:115], v[62:63], v[208:209]
  v_pk_fma_f32 v[210:211], v[116:117], v[62:63], v[210:211]
  v_pk_fma_f32 v[216:217], v[122:123], v[62:63], v[216:217]
  v_pk_fma_f32 v[218:219], v[124:125], v[62:63], v[218:219]
  v_mul_f32_dpp v62, v23, v37 row_newbcast:2
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[196:197], v[102:103], v[62:63], v[196:197]
  v_pk_fma_f32 v[198:199], v[104:105], v[62:63], v[198:199]
  v_pk_fma_f32 v[204:205], v[110:111], v[62:63], v[204:205]
  v_pk_fma_f32 v[206:207], v[112:113], v[62:63], v[206:207]
  v_mul_f32_dpp v62, v23, v37 row_newbcast:3
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[212:213], v[118:119], v[62:63], v[212:213]
  v_pk_fma_f32 v[214:215], v[120:121], v[62:63], v[214:215]
  v_pk_fma_f32 v[220:221], v[126:127], v[62:63], v[220:221]
  v_pk_fma_f32 v[222:223], v[128:129], v[62:63], v[222:223]
  s_waitcnt vmcnt(33)
  v_mfma_f32_16x16x32_fp8_fp8 v[98:101], acc[64:65], v[162:163], 0x0
  buffer_load_dwordx4 acc[144:147], v53, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[98:101], acc[66:67], v[164:165], v[98:101]
  v_mfma_f32_16x16x32_fp8_fp8 v[102:105], acc[64:65], v[182:183], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[102:105], acc[66:67], v[184:185], v[102:105]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[68:69], v[162:163], 0x0
  buffer_load_dwordx4 acc[148:151], v54, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[70:71], v[164:165], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[68:69], v[182:183], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[70:71], v[184:185], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[72:73], v[162:163], 0x0
  buffer_load_dwordx4 acc[152:155], v55, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[74:75], v[164:165], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[72:73], v[182:183], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[74:75], v[184:185], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[76:77], v[162:163], 0x0
  buffer_load_dwordx4 acc[156:159], v56, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[78:79], v[164:165], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[76:77], v[182:183], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[78:79], v[184:185], v[126:129]
  v_mul_f32_dpp v62, v23, v38 row_newbcast:4
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[192:193], v[98:99], v[62:63], v[192:193]
  v_pk_fma_f32 v[194:195], v[100:101], v[62:63], v[194:195]
  v_pk_fma_f32 v[200:201], v[106:107], v[62:63], v[200:201]
  v_pk_fma_f32 v[202:203], v[108:109], v[62:63], v[202:203]
  v_mul_f32_dpp v62, v23, v38 row_newbcast:5
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[208:209], v[114:115], v[62:63], v[208:209]
  v_pk_fma_f32 v[210:211], v[116:117], v[62:63], v[210:211]
  v_pk_fma_f32 v[216:217], v[122:123], v[62:63], v[216:217]
  v_pk_fma_f32 v[218:219], v[124:125], v[62:63], v[218:219]
  v_mul_f32_dpp v62, v23, v39 row_newbcast:4
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[196:197], v[102:103], v[62:63], v[196:197]
  v_pk_fma_f32 v[198:199], v[104:105], v[62:63], v[198:199]
  v_pk_fma_f32 v[204:205], v[110:111], v[62:63], v[204:205]
  v_pk_fma_f32 v[206:207], v[112:113], v[62:63], v[206:207]
  v_mul_f32_dpp v62, v23, v39 row_newbcast:5
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[212:213], v[118:119], v[62:63], v[212:213]
  v_pk_fma_f32 v[214:215], v[120:121], v[62:63], v[214:215]
  v_pk_fma_f32 v[220:221], v[126:127], v[62:63], v[220:221]
  v_pk_fma_f32 v[222:223], v[128:129], v[62:63], v[222:223]
  s_add_u32 s60, 0x200, s80
  s_cmp_lt_u32 s60, s81
  s_cselect_b32 s56, s56, 0x0
  s_cselect_b32 s78, s78, 0x0
  s_cselect_b32 s79, s79, 0x0
  s_add_u32 s12, s12, s56
  s_addc_u32 s13, s13, 0x0
  s_add_u32 s16, s16, s79
  s_addc_u32 s17, s17, 0x0
  v_mov_b32 v62, v25
  v_mov_b32 v63, v25
  v_pk_mul_f32 v[192:193], v[62:63], v[192:193]
  v_pk_mul_f32 v[194:195], v[62:63], v[194:195]
  v_pk_mul_f32 v[200:201], v[62:63], v[200:201]
  v_pk_mul_f32 v[202:203], v[62:63], v[202:203]
  v_pk_mul_f32 v[208:209], v[62:63], v[208:209]
  v_pk_mul_f32 v[210:211], v[62:63], v[210:211]
  v_pk_mul_f32 v[216:217], v[62:63], v[216:217]
  v_pk_mul_f32 v[218:219], v[62:63], v[218:219]
  v_mov_b32 v62, v26
  v_mov_b32 v63, v26
  v_pk_mul_f32 v[196:197], v[62:63], v[196:197]
  v_pk_mul_f32 v[198:199], v[62:63], v[198:199]
  v_pk_mul_f32 v[204:205], v[62:63], v[204:205]
  v_pk_mul_f32 v[206:207], v[62:63], v[206:207]
  v_pk_mul_f32 v[212:213], v[62:63], v[212:213]
  v_pk_mul_f32 v[214:215], v[62:63], v[214:215]
  v_pk_mul_f32 v[220:221], v[62:63], v[220:221]
  v_pk_mul_f32 v[222:223], v[62:63], v[222:223]
  v_cmp_u_f32_e64 s[48:49], v192, v192
  v_add3_u32 v57, v192, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v193, v193
  v_add3_u32 v57, v193, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v192, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v194, v194
  v_add3_u32 v57, v194, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v195, v195
  v_add3_u32 v57, v195, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v193, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v196, v196
  v_add3_u32 v57, v196, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v197, v197
  v_add3_u32 v57, v197, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v194, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v198, v198
  v_add3_u32 v57, v198, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v199, v199
  v_add3_u32 v57, v199, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v195, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v200, v200
  v_add3_u32 v57, v200, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v201, v201
  v_add3_u32 v57, v201, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v196, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v202, v202
  v_add3_u32 v57, v202, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v203, v203
  v_add3_u32 v57, v203, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v197, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v204, v204
  v_add3_u32 v57, v204, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v205, v205
  v_add3_u32 v57, v205, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v198, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v206, v206
  v_add3_u32 v57, v206, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v207, v207
  v_add3_u32 v57, v207, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v199, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v208, v208
  v_add3_u32 v57, v208, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v209, v209
  v_add3_u32 v57, v209, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v200, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v210, v210
  v_add3_u32 v57, v210, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v211, v211
  v_add3_u32 v57, v211, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v201, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v212, v212
  v_add3_u32 v57, v212, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v213, v213
  v_add3_u32 v57, v213, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v202, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v214, v214
  v_add3_u32 v57, v214, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v215, v215
  v_add3_u32 v57, v215, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v203, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v216, v216
  v_add3_u32 v57, v216, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v217, v217
  v_add3_u32 v57, v217, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v204, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v218, v218
  v_add3_u32 v57, v218, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v219, v219
  v_add3_u32 v57, v219, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v205, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v220, v220
  v_add3_u32 v57, v220, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v221, v221
  v_add3_u32 v57, v221, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v206, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v222, v222
  v_add3_u32 v57, v222, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v223, v223
  v_add3_u32 v57, v223, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v207, v63, v62, s52
  s_cmp_ge_u32 s80, 0x200
  s_cselect_b32 s59, 0x200, s59
  s_mov_b64 exec, s[20:21]
  global_atomic_pk_add_bf16 v82, v66, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[20:21]
  global_atomic_pk_add_bf16 v82, v67, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[22:23]
  global_atomic_pk_add_bf16 v84, v68, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[22:23]
  global_atomic_pk_add_bf16 v84, v69, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[24:25]
  global_atomic_pk_add_bf16 v86, v70, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[24:25]
  global_atomic_pk_add_bf16 v86, v71, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[26:27]
  global_atomic_pk_add_bf16 v88, v72, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[26:27]
  global_atomic_pk_add_bf16 v88, v73, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[28:29]
  global_atomic_pk_add_bf16 v90, v74, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[28:29]
  global_atomic_pk_add_bf16 v90, v75, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[30:31]
  global_atomic_pk_add_bf16 v92, v76, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[30:31]
  global_atomic_pk_add_bf16 v92, v77, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[32:33]
  global_atomic_pk_add_bf16 v94, v78, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[32:33]
  global_atomic_pk_add_bf16 v94, v79, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[34:35]
  global_atomic_pk_add_bf16 v96, v80, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[34:35]
  global_atomic_pk_add_bf16 v96, v81, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_add_u32 s8, s8, s59
  s_addc_u32 s9, s9, 0x0
  s_addk_i32 s80, 256
  s_cmp_lt_i32 s80, s81
  s_cbranch_scc0 label_aligned_exit
  s_waitcnt vmcnt(32) & lgkmcnt(0)
  s_barrier
  v_mfma_f32_16x16x32_fp8_fp8 v[224:227], acc[80:81], v[146:147], 0x0
  buffer_load_dwordx4 acc[0:3], v53, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[224:227], acc[82:83], v[148:149], v[224:227]
  ds_read_b32 v66, v5 offset:38144
  ds_read_b32 v67, v5 offset:42496
  v_mfma_f32_16x16x32_fp8_fp8 v[228:231], acc[80:81], v[166:167], 0x0
  buffer_load_dword v23, v6, s[16:19], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[228:231], acc[82:83], v[168:169], v[228:231]
  ds_read_b32 v68, v5 offset:38176
  ds_read_b32 v69, v5 offset:42528
  v_mfma_f32_16x16x32_fp8_fp8 v[232:235], acc[84:85], v[146:147], 0x0
  buffer_load_dwordx4 acc[4:7], v54, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[232:235], acc[86:87], v[148:149], v[232:235]
  ds_read_b32 v70, v5 offset:38208
  ds_read_b32 v71, v5 offset:42560
  v_mfma_f32_16x16x32_fp8_fp8 v[236:239], acc[84:85], v[166:167], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[236:239], acc[86:87], v[168:169], v[236:239]
  ds_read_b32 v72, v5 offset:38240
  ds_read_b32 v73, v5 offset:42592
  v_mfma_f32_16x16x32_fp8_fp8 v[240:243], acc[88:89], v[146:147], 0x0
  buffer_load_dwordx4 acc[8:11], v55, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[240:243], acc[90:91], v[148:149], v[240:243]
  ds_read_b32 v74, v5 offset:46848
  ds_read_b32 v75, v5 offset:51200
  v_mfma_f32_16x16x32_fp8_fp8 v[244:247], acc[88:89], v[166:167], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[244:247], acc[90:91], v[168:169], v[244:247]
  ds_read_b32 v76, v5 offset:46880
  ds_read_b32 v77, v5 offset:51232
  v_mfma_f32_16x16x32_fp8_fp8 v[248:251], acc[92:93], v[146:147], 0x0
  buffer_load_dwordx4 acc[12:15], v56, s[12:15], 0x0 offen
  s_add_u32 s12, s12, s78
  s_addc_u32 s13, s13, 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[248:251], acc[94:95], v[148:149], v[248:251]
  ds_read_b32 v78, v5 offset:46912
  ds_read_b32 v79, v5 offset:51264
  v_mfma_f32_16x16x32_fp8_fp8 v[252:255], acc[92:93], v[166:167], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[252:255], acc[94:95], v[168:169], v[252:255]
  ds_read_b32 v80, v5 offset:46944
  ds_read_b32 v81, v5 offset:51296
  s_waitcnt vmcnt(33)
  v_mfma_f32_16x16x32_fp8_fp8 v[224:227], acc[96:97], v[150:151], v[224:227]
  buffer_load_dwordx4 acc[16:19], v53, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[224:227], acc[98:99], v[152:153], v[224:227]
  v_mfma_f32_16x16x32_fp8_fp8 v[228:231], acc[96:97], v[170:171], v[228:231]
  v_mfma_f32_16x16x32_fp8_fp8 v[228:231], acc[98:99], v[172:173], v[228:231]
  v_mfma_f32_16x16x32_fp8_fp8 v[232:235], acc[100:101], v[150:151], v[232:235]
  buffer_load_dwordx4 acc[20:23], v54, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[232:235], acc[102:103], v[152:153], v[232:235]
  v_mfma_f32_16x16x32_fp8_fp8 v[236:239], acc[100:101], v[170:171], v[236:239]
  v_mfma_f32_16x16x32_fp8_fp8 v[236:239], acc[102:103], v[172:173], v[236:239]
  v_mfma_f32_16x16x32_fp8_fp8 v[240:243], acc[104:105], v[150:151], v[240:243]
  buffer_load_dwordx4 acc[24:27], v55, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[240:243], acc[106:107], v[152:153], v[240:243]
  v_mfma_f32_16x16x32_fp8_fp8 v[244:247], acc[104:105], v[170:171], v[244:247]
  v_mfma_f32_16x16x32_fp8_fp8 v[244:247], acc[106:107], v[172:173], v[244:247]
  v_mfma_f32_16x16x32_fp8_fp8 v[248:251], acc[108:109], v[150:151], v[248:251]
  buffer_load_dwordx4 acc[28:31], v56, s[12:15], 0x0 offen
  s_add_u32 s12, s12, s78
  s_addc_u32 s13, s13, 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[248:251], acc[110:111], v[152:153], v[248:251]
  v_mfma_f32_16x16x32_fp8_fp8 v[252:255], acc[108:109], v[170:171], v[252:255]
  v_mfma_f32_16x16x32_fp8_fp8 v[252:255], acc[110:111], v[172:173], v[252:255]
  v_mul_f32_dpp v62, v24, v34 row_newbcast:0
  v_mov_b32 v63, v62
  v_pk_mul_f32 v[224:225], v[62:63], v[224:225]
  v_pk_mul_f32 v[226:227], v[62:63], v[226:227]
  v_pk_mul_f32 v[232:233], v[62:63], v[232:233]
  v_pk_mul_f32 v[234:235], v[62:63], v[234:235]
  v_mul_f32_dpp v62, v24, v34 row_newbcast:1
  v_mov_b32 v63, v62
  v_pk_mul_f32 v[240:241], v[62:63], v[240:241]
  v_pk_mul_f32 v[242:243], v[62:63], v[242:243]
  v_pk_mul_f32 v[248:249], v[62:63], v[248:249]
  v_pk_mul_f32 v[250:251], v[62:63], v[250:251]
  v_mul_f32_dpp v62, v24, v35 row_newbcast:0
  v_mov_b32 v63, v62
  v_pk_mul_f32 v[228:229], v[62:63], v[228:229]
  v_pk_mul_f32 v[230:231], v[62:63], v[230:231]
  v_pk_mul_f32 v[236:237], v[62:63], v[236:237]
  v_pk_mul_f32 v[238:239], v[62:63], v[238:239]
  v_mul_f32_dpp v62, v24, v35 row_newbcast:1
  v_mov_b32 v63, v62
  v_pk_mul_f32 v[244:245], v[62:63], v[244:245]
  v_pk_mul_f32 v[246:247], v[62:63], v[246:247]
  v_pk_mul_f32 v[252:253], v[62:63], v[252:253]
  v_pk_mul_f32 v[254:255], v[62:63], v[254:255]
  s_waitcnt vmcnt(33)
  v_mfma_f32_16x16x32_fp8_fp8 v[98:101], acc[112:113], v[154:155], 0x0
  buffer_load_dwordx4 acc[32:35], v53, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[98:101], acc[114:115], v[156:157], v[98:101]
  ds_write_b64 v4, v[192:193] offset:20736
  v_mfma_f32_16x16x32_fp8_fp8 v[102:105], acc[112:113], v[174:175], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[102:105], acc[114:115], v[176:177], v[102:105]
  ds_write_b64 v4, v[194:195] offset:29440
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[116:117], v[154:155], 0x0
  buffer_load_dwordx4 acc[36:39], v54, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[118:119], v[156:157], v[106:109]
  ds_write_b64 v4, v[196:197] offset:22912
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[116:117], v[174:175], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[118:119], v[176:177], v[110:113]
  ds_write_b64 v4, v[198:199] offset:31616
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[120:121], v[154:155], 0x0
  buffer_load_dwordx4 acc[40:43], v55, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[122:123], v[156:157], v[114:117]
  ds_write_b64 v4, v[200:201] offset:25088
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[120:121], v[174:175], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[122:123], v[176:177], v[118:121]
  ds_write_b64 v4, v[202:203] offset:33792
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[124:125], v[154:155], 0x0
  buffer_load_dwordx4 acc[44:47], v56, s[12:15], 0x0 offen
  s_add_u32 s12, s12, s78
  s_addc_u32 s13, s13, 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[126:127], v[156:157], v[122:125]
  ds_write_b64 v4, v[204:205] offset:27264
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[124:125], v[174:175], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[126:127], v[176:177], v[126:129]
  ds_write_b64 v4, v[206:207] offset:35968
  s_waitcnt vmcnt(33)
  v_mfma_f32_16x16x32_fp8_fp8 v[98:101], acc[128:129], v[158:159], v[98:101]
  buffer_load_dwordx4 acc[48:51], v53, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[98:101], acc[130:131], v[160:161], v[98:101]
  v_mfma_f32_16x16x32_fp8_fp8 v[102:105], acc[128:129], v[178:179], v[102:105]
  v_mfma_f32_16x16x32_fp8_fp8 v[102:105], acc[130:131], v[180:181], v[102:105]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[132:133], v[158:159], v[106:109]
  buffer_load_dwordx4 acc[52:55], v54, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[134:135], v[160:161], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[132:133], v[178:179], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[134:135], v[180:181], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[136:137], v[158:159], v[114:117]
  buffer_load_dwordx4 acc[56:59], v55, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[138:139], v[160:161], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[136:137], v[178:179], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[138:139], v[180:181], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[140:141], v[158:159], v[122:125]
  buffer_load_dwordx4 acc[60:63], v56, s[12:15], 0x0 offen
  s_add_u32 s12, s12, s78
  s_addc_u32 s13, s13, 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[142:143], v[160:161], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[140:141], v[178:179], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[142:143], v[180:181], v[126:129]
  v_mul_f32_dpp v62, v24, v36 row_newbcast:2
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[224:225], v[98:99], v[62:63], v[224:225]
  v_pk_fma_f32 v[226:227], v[100:101], v[62:63], v[226:227]
  v_pk_fma_f32 v[232:233], v[106:107], v[62:63], v[232:233]
  v_pk_fma_f32 v[234:235], v[108:109], v[62:63], v[234:235]
  v_mul_f32_dpp v62, v24, v36 row_newbcast:3
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[240:241], v[114:115], v[62:63], v[240:241]
  v_pk_fma_f32 v[242:243], v[116:117], v[62:63], v[242:243]
  v_pk_fma_f32 v[248:249], v[122:123], v[62:63], v[248:249]
  v_pk_fma_f32 v[250:251], v[124:125], v[62:63], v[250:251]
  v_mul_f32_dpp v62, v24, v37 row_newbcast:2
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[228:229], v[102:103], v[62:63], v[228:229]
  v_pk_fma_f32 v[230:231], v[104:105], v[62:63], v[230:231]
  v_pk_fma_f32 v[236:237], v[110:111], v[62:63], v[236:237]
  v_pk_fma_f32 v[238:239], v[112:113], v[62:63], v[238:239]
  v_mul_f32_dpp v62, v24, v37 row_newbcast:3
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[244:245], v[118:119], v[62:63], v[244:245]
  v_pk_fma_f32 v[246:247], v[120:121], v[62:63], v[246:247]
  v_pk_fma_f32 v[252:253], v[126:127], v[62:63], v[252:253]
  v_pk_fma_f32 v[254:255], v[128:129], v[62:63], v[254:255]
  s_waitcnt vmcnt(33)
  v_mfma_f32_16x16x32_fp8_fp8 v[98:101], acc[144:145], v[162:163], 0x0
  buffer_load_dwordx4 acc[64:67], v53, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[98:101], acc[146:147], v[164:165], v[98:101]
  v_mfma_f32_16x16x32_fp8_fp8 v[102:105], acc[144:145], v[182:183], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[102:105], acc[146:147], v[184:185], v[102:105]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[148:149], v[162:163], 0x0
  buffer_load_dwordx4 acc[68:71], v54, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[150:151], v[164:165], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[148:149], v[182:183], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[150:151], v[184:185], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[152:153], v[162:163], 0x0
  buffer_load_dwordx4 acc[72:75], v55, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[154:155], v[164:165], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[152:153], v[182:183], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[154:155], v[184:185], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[156:157], v[162:163], 0x0
  buffer_load_dwordx4 acc[76:79], v56, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[158:159], v[164:165], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[156:157], v[182:183], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[158:159], v[184:185], v[126:129]
  v_mul_f32_dpp v62, v24, v38 row_newbcast:4
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[224:225], v[98:99], v[62:63], v[224:225]
  v_pk_fma_f32 v[226:227], v[100:101], v[62:63], v[226:227]
  v_pk_fma_f32 v[232:233], v[106:107], v[62:63], v[232:233]
  v_pk_fma_f32 v[234:235], v[108:109], v[62:63], v[234:235]
  v_mul_f32_dpp v62, v24, v38 row_newbcast:5
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[240:241], v[114:115], v[62:63], v[240:241]
  v_pk_fma_f32 v[242:243], v[116:117], v[62:63], v[242:243]
  v_pk_fma_f32 v[248:249], v[122:123], v[62:63], v[248:249]
  v_pk_fma_f32 v[250:251], v[124:125], v[62:63], v[250:251]
  v_mul_f32_dpp v62, v24, v39 row_newbcast:4
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[228:229], v[102:103], v[62:63], v[228:229]
  v_pk_fma_f32 v[230:231], v[104:105], v[62:63], v[230:231]
  v_pk_fma_f32 v[236:237], v[110:111], v[62:63], v[236:237]
  v_pk_fma_f32 v[238:239], v[112:113], v[62:63], v[238:239]
  v_mul_f32_dpp v62, v24, v39 row_newbcast:5
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[244:245], v[118:119], v[62:63], v[244:245]
  v_pk_fma_f32 v[246:247], v[120:121], v[62:63], v[246:247]
  v_pk_fma_f32 v[252:253], v[126:127], v[62:63], v[252:253]
  v_pk_fma_f32 v[254:255], v[128:129], v[62:63], v[254:255]
  s_add_u32 s60, 0x200, s80
  s_cmp_lt_u32 s60, s81
  s_cselect_b32 s56, s56, 0x0
  s_cselect_b32 s78, s78, 0x0
  s_cselect_b32 s79, s79, 0x0
  s_add_u32 s12, s12, s56
  s_addc_u32 s13, s13, 0x0
  s_add_u32 s16, s16, s79
  s_addc_u32 s17, s17, 0x0
  v_mov_b32 v62, v25
  v_mov_b32 v63, v25
  v_pk_mul_f32 v[224:225], v[62:63], v[224:225]
  v_pk_mul_f32 v[226:227], v[62:63], v[226:227]
  v_pk_mul_f32 v[232:233], v[62:63], v[232:233]
  v_pk_mul_f32 v[234:235], v[62:63], v[234:235]
  v_pk_mul_f32 v[240:241], v[62:63], v[240:241]
  v_pk_mul_f32 v[242:243], v[62:63], v[242:243]
  v_pk_mul_f32 v[248:249], v[62:63], v[248:249]
  v_pk_mul_f32 v[250:251], v[62:63], v[250:251]
  v_mov_b32 v62, v26
  v_mov_b32 v63, v26
  v_pk_mul_f32 v[228:229], v[62:63], v[228:229]
  v_pk_mul_f32 v[230:231], v[62:63], v[230:231]
  v_pk_mul_f32 v[236:237], v[62:63], v[236:237]
  v_pk_mul_f32 v[238:239], v[62:63], v[238:239]
  v_pk_mul_f32 v[244:245], v[62:63], v[244:245]
  v_pk_mul_f32 v[246:247], v[62:63], v[246:247]
  v_pk_mul_f32 v[252:253], v[62:63], v[252:253]
  v_pk_mul_f32 v[254:255], v[62:63], v[254:255]
  v_cmp_u_f32_e64 s[48:49], v224, v224
  v_add3_u32 v57, v224, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v225, v225
  v_add3_u32 v57, v225, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v224, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v226, v226
  v_add3_u32 v57, v226, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v227, v227
  v_add3_u32 v57, v227, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v225, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v228, v228
  v_add3_u32 v57, v228, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v229, v229
  v_add3_u32 v57, v229, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v226, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v230, v230
  v_add3_u32 v57, v230, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v231, v231
  v_add3_u32 v57, v231, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v227, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v232, v232
  v_add3_u32 v57, v232, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v233, v233
  v_add3_u32 v57, v233, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v228, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v234, v234
  v_add3_u32 v57, v234, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v235, v235
  v_add3_u32 v57, v235, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v229, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v236, v236
  v_add3_u32 v57, v236, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v237, v237
  v_add3_u32 v57, v237, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v230, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v238, v238
  v_add3_u32 v57, v238, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v239, v239
  v_add3_u32 v57, v239, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v231, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v240, v240
  v_add3_u32 v57, v240, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v241, v241
  v_add3_u32 v57, v241, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v232, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v242, v242
  v_add3_u32 v57, v242, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v243, v243
  v_add3_u32 v57, v243, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v233, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v244, v244
  v_add3_u32 v57, v244, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v245, v245
  v_add3_u32 v57, v245, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v234, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v246, v246
  v_add3_u32 v57, v246, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v247, v247
  v_add3_u32 v57, v247, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v235, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v248, v248
  v_add3_u32 v57, v248, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v249, v249
  v_add3_u32 v57, v249, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v236, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v250, v250
  v_add3_u32 v57, v250, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v251, v251
  v_add3_u32 v57, v251, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v237, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v252, v252
  v_add3_u32 v57, v252, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v253, v253
  v_add3_u32 v57, v253, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v238, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v254, v254
  v_add3_u32 v57, v254, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v255, v255
  v_add3_u32 v57, v255, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v239, v63, v62, s52
  s_cmp_ge_u32 s80, 0x200
  s_cselect_b32 s59, 0x200, s59
  s_mov_b64 exec, s[20:21]
  global_atomic_pk_add_bf16 v82, v66, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[20:21]
  global_atomic_pk_add_bf16 v82, v67, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[22:23]
  global_atomic_pk_add_bf16 v84, v68, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[22:23]
  global_atomic_pk_add_bf16 v84, v69, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[24:25]
  global_atomic_pk_add_bf16 v86, v70, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[24:25]
  global_atomic_pk_add_bf16 v86, v71, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[26:27]
  global_atomic_pk_add_bf16 v88, v72, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[26:27]
  global_atomic_pk_add_bf16 v88, v73, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[28:29]
  global_atomic_pk_add_bf16 v90, v74, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[28:29]
  global_atomic_pk_add_bf16 v90, v75, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[30:31]
  global_atomic_pk_add_bf16 v92, v76, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[30:31]
  global_atomic_pk_add_bf16 v92, v77, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[32:33]
  global_atomic_pk_add_bf16 v94, v78, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[32:33]
  global_atomic_pk_add_bf16 v94, v79, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[34:35]
  global_atomic_pk_add_bf16 v96, v80, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[34:35]
  global_atomic_pk_add_bf16 v96, v81, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_add_u32 s8, s8, s59
  s_addc_u32 s9, s9, 0x0
  s_addk_i32 s80, 256
  s_cmp_lt_i32 s80, s81
  s_cbranch_scc0 label_aligned_exit
  s_branch label_gemm2_pi1
  label_tg_odd:
  s_cmp_lt_i32 s7, 0x2
  s_cbranch_scc0 label_gemm0_pi3
  label_gemm0_pi2:
  s_waitcnt vmcnt(12) & lgkmcnt(0)
  s_barrier
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[0:1], v[192:193], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[2:3], v[194:195], v[106:109]
  buffer_load_dwordx4 acc[80:83], v48, s[92:95], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[4:5], v[196:197], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[6:7], v[198:199], v[106:109]
  buffer_load_dword v40, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x100, s51
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[0:1], v[208:209], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[2:3], v[210:211], v[110:113]
  buffer_load_dwordx4 acc[84:87], v48, s[92:95], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[4:5], v[212:213], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[6:7], v[214:215], v[110:113]
  buffer_load_dword v41, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x200, s51
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[16:17], v[192:193], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[18:19], v[194:195], v[114:117]
  buffer_load_dwordx4 acc[96:99], v49, s[92:95], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[20:21], v[196:197], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[22:23], v[198:199], v[114:117]
  buffer_load_dword v42, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x300, s51
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[16:17], v[208:209], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[18:19], v[210:211], v[118:121]
  buffer_load_dwordx4 acc[100:103], v49, s[92:95], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[20:21], v[212:213], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[22:23], v[214:215], v[118:121]
  buffer_load_dword v43, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x400, s51
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[32:33], v[192:193], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[34:35], v[194:195], v[122:125]
  buffer_load_dwordx4 acc[112:115], v50, s[92:95], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[36:37], v[196:197], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[38:39], v[198:199], v[122:125]
  buffer_load_dword v44, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x500, s51
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[32:33], v[208:209], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[34:35], v[210:211], v[126:129]
  buffer_load_dwordx4 acc[116:119], v50, s[92:95], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[36:37], v[212:213], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[38:39], v[214:215], v[126:129]
  buffer_load_dword v45, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x600, s51
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[48:49], v[192:193], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[50:51], v[194:195], v[130:133]
  buffer_load_dwordx4 acc[128:131], v51, s[92:95], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[52:53], v[196:197], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[54:55], v[198:199], v[130:133]
  buffer_load_dword v46, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x700, s51
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[48:49], v[208:209], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[50:51], v[210:211], v[134:137]
  buffer_load_dwordx4 acc[132:135], v51, s[92:95], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[52:53], v[212:213], v[134:137]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[54:55], v[214:215], v[134:137]
  buffer_load_dword v47, s[20:23], 0x0 offen lds
  s_add_u32 m0, s51, s76
  s_waitcnt vmcnt(26)
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[64:65], v[192:193], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[66:67], v[194:195], v[138:141]
  buffer_load_dwordx4 acc[144:147], v52, s[92:95], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[68:69], v[196:197], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[70:71], v[198:199], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[64:65], v[208:209], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[66:67], v[210:211], v[142:145]
  buffer_load_dwordx4 acc[148:151], v52, s[92:95], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[68:69], v[212:213], v[142:145]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[70:71], v[214:215], v[142:145]
  buffer_load_dword v7, s[28:31], 0x0 offen lds
  s_add_u32 m0, 0x0, s50
  buffer_load_dword v24, v13, s[32:35], 0x0 offen
  v_mul_f32_dpp v62, v23, v15 row_newbcast:0
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[146:147], v[106:107], v[62:63], v[146:147]
  v_pk_fma_f32 v[148:149], v[108:109], v[62:63], v[148:149]
  v_mul_f32_dpp v62, v23, v15 row_newbcast:1
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[154:155], v[114:115], v[62:63], v[154:155]
  v_pk_fma_f32 v[156:157], v[116:117], v[62:63], v[156:157]
  v_pk_fma_f32 v[162:163], v[122:123], v[62:63], v[162:163]
  v_pk_fma_f32 v[164:165], v[124:125], v[62:63], v[164:165]
  v_mul_f32_dpp v62, v23, v15 row_newbcast:2
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[170:171], v[130:131], v[62:63], v[170:171]
  v_pk_fma_f32 v[172:173], v[132:133], v[62:63], v[172:173]
  v_pk_fma_f32 v[178:179], v[138:139], v[62:63], v[178:179]
  v_pk_fma_f32 v[180:181], v[140:141], v[62:63], v[180:181]
  v_mul_f32_dpp v62, v23, v16 row_newbcast:0
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[150:151], v[110:111], v[62:63], v[150:151]
  v_pk_fma_f32 v[152:153], v[112:113], v[62:63], v[152:153]
  v_mul_f32_dpp v62, v23, v16 row_newbcast:1
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[158:159], v[118:119], v[62:63], v[158:159]
  v_pk_fma_f32 v[160:161], v[120:121], v[62:63], v[160:161]
  v_pk_fma_f32 v[166:167], v[126:127], v[62:63], v[166:167]
  v_pk_fma_f32 v[168:169], v[128:129], v[62:63], v[168:169]
  v_mul_f32_dpp v62, v23, v16 row_newbcast:2
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[174:175], v[134:135], v[62:63], v[174:175]
  v_pk_fma_f32 v[176:177], v[136:137], v[62:63], v[176:177]
  v_pk_fma_f32 v[182:183], v[142:143], v[62:63], v[182:183]
  v_pk_fma_f32 v[184:185], v[144:145], v[62:63], v[184:185]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[8:9], v[200:201], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[10:11], v[202:203], v[106:109]
  buffer_load_dwordx4 acc[88:91], v48, s[92:95], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[12:13], v[204:205], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[14:15], v[206:207], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[8:9], v[216:217], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[10:11], v[218:219], v[110:113]
  buffer_load_dwordx4 acc[92:95], v48, s[92:95], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[12:13], v[220:221], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[14:15], v[222:223], v[110:113]
  s_waitcnt vmcnt(26)
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[24:25], v[200:201], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[26:27], v[202:203], v[114:117]
  buffer_load_dwordx4 acc[104:107], v49, s[92:95], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[28:29], v[204:205], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[30:31], v[206:207], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[24:25], v[216:217], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[26:27], v[218:219], v[118:121]
  buffer_load_dwordx4 acc[108:111], v49, s[92:95], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[28:29], v[220:221], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[30:31], v[222:223], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[40:41], v[200:201], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[42:43], v[202:203], v[122:125]
  buffer_load_dwordx4 acc[120:123], v50, s[92:95], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[44:45], v[204:205], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[46:47], v[206:207], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[40:41], v[216:217], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[42:43], v[218:219], v[126:129]
  buffer_load_dwordx4 acc[124:127], v50, s[92:95], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[44:45], v[220:221], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[46:47], v[222:223], v[126:129]
  s_waitcnt vmcnt(26)
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[56:57], v[200:201], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[58:59], v[202:203], v[130:133]
  buffer_load_dwordx4 acc[136:139], v51, s[92:95], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[60:61], v[204:205], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[62:63], v[206:207], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[56:57], v[216:217], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[58:59], v[218:219], v[134:137]
  buffer_load_dwordx4 acc[140:143], v51, s[92:95], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[60:61], v[220:221], v[134:137]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[62:63], v[222:223], v[134:137]
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[72:73], v[200:201], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[74:75], v[202:203], v[138:141]
  buffer_load_dwordx4 acc[152:155], v52, s[92:95], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[76:77], v[204:205], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[78:79], v[206:207], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[72:73], v[216:217], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[74:75], v[218:219], v[142:145]
  buffer_load_dwordx4 acc[156:159], v52, s[92:95], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[76:77], v[220:221], v[142:145]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[78:79], v[222:223], v[142:145]
  v_mul_f32_dpp v62, v23, v17 row_newbcast:4
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[146:147], v[106:107], v[62:63], v[146:147]
  v_pk_fma_f32 v[148:149], v[108:109], v[62:63], v[148:149]
  v_mul_f32_dpp v62, v23, v17 row_newbcast:5
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[154:155], v[114:115], v[62:63], v[154:155]
  v_pk_fma_f32 v[156:157], v[116:117], v[62:63], v[156:157]
  v_pk_fma_f32 v[162:163], v[122:123], v[62:63], v[162:163]
  v_pk_fma_f32 v[164:165], v[124:125], v[62:63], v[164:165]
  v_mul_f32_dpp v62, v23, v17 row_newbcast:6
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[170:171], v[130:131], v[62:63], v[170:171]
  v_pk_fma_f32 v[172:173], v[132:133], v[62:63], v[172:173]
  v_pk_fma_f32 v[178:179], v[138:139], v[62:63], v[178:179]
  v_pk_fma_f32 v[180:181], v[140:141], v[62:63], v[180:181]
  v_mul_f32_dpp v62, v23, v18 row_newbcast:4
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[150:151], v[110:111], v[62:63], v[150:151]
  v_pk_fma_f32 v[152:153], v[112:113], v[62:63], v[152:153]
  v_mul_f32_dpp v62, v23, v18 row_newbcast:5
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[158:159], v[118:119], v[62:63], v[158:159]
  v_pk_fma_f32 v[160:161], v[120:121], v[62:63], v[160:161]
  v_pk_fma_f32 v[166:167], v[126:127], v[62:63], v[166:167]
  v_pk_fma_f32 v[168:169], v[128:129], v[62:63], v[168:169]
  v_mul_f32_dpp v62, v23, v18 row_newbcast:6
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[174:175], v[134:135], v[62:63], v[174:175]
  v_pk_fma_f32 v[176:177], v[136:137], v[62:63], v[176:177]
  v_pk_fma_f32 v[182:183], v[142:143], v[62:63], v[182:183]
  v_pk_fma_f32 v[184:185], v[144:145], v[62:63], v[184:185]
  s_add_u32 s60, 0x100, s80
  s_cmp_lt_u32 s60, s81
  s_cselect_b32 s4, s4, 0x0
  s_add_u32 s32, s32, s4
  s_addc_u32 s33, s33, 0x0
  s_waitcnt vmcnt(12)
  s_barrier
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[80:81], v[192:193], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[82:83], v[194:195], v[106:109]
  buffer_load_dwordx4 acc[0:3], v48, s[24:27], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[84:85], v[196:197], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[86:87], v[198:199], v[106:109]
  buffer_load_dword v23, v11, s[32:35], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[80:81], v[208:209], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[82:83], v[210:211], v[110:113]
  buffer_load_dwordx4 acc[4:7], v48, s[24:27], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[84:85], v[212:213], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[86:87], v[214:215], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[96:97], v[192:193], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[98:99], v[194:195], v[114:117]
  buffer_load_dwordx4 acc[16:19], v49, s[24:27], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[100:101], v[196:197], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[102:103], v[198:199], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[96:97], v[208:209], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[98:99], v[210:211], v[118:121]
  buffer_load_dwordx4 acc[20:23], v49, s[24:27], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[100:101], v[212:213], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[102:103], v[214:215], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[112:113], v[192:193], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[114:115], v[194:195], v[122:125]
  buffer_load_dwordx4 acc[32:35], v50, s[24:27], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[116:117], v[196:197], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[118:119], v[198:199], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[112:113], v[208:209], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[114:115], v[210:211], v[126:129]
  buffer_load_dwordx4 acc[36:39], v50, s[24:27], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[116:117], v[212:213], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[118:119], v[214:215], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[128:129], v[192:193], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[130:131], v[194:195], v[130:133]
  buffer_load_dwordx4 acc[48:51], v51, s[24:27], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[132:133], v[196:197], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[134:135], v[198:199], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[128:129], v[208:209], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[130:131], v[210:211], v[134:137]
  buffer_load_dwordx4 acc[52:55], v51, s[24:27], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[132:133], v[212:213], v[134:137]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[134:135], v[214:215], v[134:137]
  s_waitcnt vmcnt(17)
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[144:145], v[192:193], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[146:147], v[194:195], v[138:141]
  buffer_load_dwordx4 acc[64:67], v52, s[24:27], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[148:149], v[196:197], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[150:151], v[198:199], v[138:141]
  ds_read_b128 v[224:227], v2 offset:9344
  ds_read_b32 v19, v3 offset:17664
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[144:145], v[208:209], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[146:147], v[210:211], v[142:145]
  buffer_load_dwordx4 acc[68:71], v52, s[24:27], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[148:149], v[212:213], v[142:145]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[150:151], v[214:215], v[142:145]
  ds_read_b128 v[228:231], v2 offset:9408
  ds_read_b32 v20, v3 offset:17920
  v_mul_f32_dpp v62, v24, v15 row_newbcast:0
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[66:67], v[106:107], v[62:63], v[66:67]
  v_pk_fma_f32 v[68:69], v[108:109], v[62:63], v[68:69]
  v_mul_f32_dpp v62, v24, v15 row_newbcast:1
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[74:75], v[114:115], v[62:63], v[74:75]
  v_pk_fma_f32 v[76:77], v[116:117], v[62:63], v[76:77]
  v_pk_fma_f32 v[82:83], v[122:123], v[62:63], v[82:83]
  v_pk_fma_f32 v[84:85], v[124:125], v[62:63], v[84:85]
  v_mul_f32_dpp v62, v24, v15 row_newbcast:2
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[90:91], v[130:131], v[62:63], v[90:91]
  v_pk_fma_f32 v[92:93], v[132:133], v[62:63], v[92:93]
  v_pk_fma_f32 v[98:99], v[138:139], v[62:63], v[98:99]
  v_pk_fma_f32 v[100:101], v[140:141], v[62:63], v[100:101]
  v_mul_f32_dpp v62, v24, v16 row_newbcast:0
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[70:71], v[110:111], v[62:63], v[70:71]
  v_pk_fma_f32 v[72:73], v[112:113], v[62:63], v[72:73]
  v_mul_f32_dpp v62, v24, v16 row_newbcast:1
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[78:79], v[118:119], v[62:63], v[78:79]
  v_pk_fma_f32 v[80:81], v[120:121], v[62:63], v[80:81]
  v_pk_fma_f32 v[86:87], v[126:127], v[62:63], v[86:87]
  v_pk_fma_f32 v[88:89], v[128:129], v[62:63], v[88:89]
  v_mul_f32_dpp v62, v24, v16 row_newbcast:2
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[94:95], v[134:135], v[62:63], v[94:95]
  v_pk_fma_f32 v[96:97], v[136:137], v[62:63], v[96:97]
  v_pk_fma_f32 v[102:103], v[142:143], v[62:63], v[102:103]
  v_pk_fma_f32 v[104:105], v[144:145], v[62:63], v[104:105]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[88:89], v[200:201], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[90:91], v[202:203], v[106:109]
  buffer_load_dwordx4 acc[8:11], v48, s[24:27], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[92:93], v[204:205], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[94:95], v[206:207], v[106:109]
  ds_read_b128 v[232:235], v2 offset:9472
  ds_read_b32 v21, v3 offset:18176
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[88:89], v[216:217], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[90:91], v[218:219], v[110:113]
  buffer_load_dwordx4 acc[12:15], v48, s[24:27], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[92:93], v[220:221], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[94:95], v[222:223], v[110:113]
  ds_read_b128 v[236:239], v2 offset:9536
  ds_read_b32 v22, v3 offset:18432
  s_waitcnt vmcnt(17)
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[104:105], v[200:201], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[106:107], v[202:203], v[114:117]
  buffer_load_dwordx4 acc[24:27], v49, s[24:27], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[108:109], v[204:205], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[110:111], v[206:207], v[114:117]
  ds_read_b128 v[240:243], v2 offset:10368
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[104:105], v[216:217], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[106:107], v[218:219], v[118:121]
  buffer_load_dwordx4 acc[28:31], v49, s[24:27], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[108:109], v[220:221], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[110:111], v[222:223], v[118:121]
  ds_read_b128 v[244:247], v2 offset:10432
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[120:121], v[200:201], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[122:123], v[202:203], v[122:125]
  buffer_load_dwordx4 acc[40:43], v50, s[24:27], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[124:125], v[204:205], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[126:127], v[206:207], v[122:125]
  ds_read_b128 v[248:251], v2 offset:10496
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[120:121], v[216:217], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[122:123], v[218:219], v[126:129]
  buffer_load_dwordx4 acc[44:47], v50, s[24:27], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[124:125], v[220:221], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[126:127], v[222:223], v[126:129]
  ds_read_b128 v[252:255], v2 offset:10560
  s_waitcnt vmcnt(17)
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[136:137], v[200:201], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[138:139], v[202:203], v[130:133]
  buffer_load_dwordx4 acc[56:59], v51, s[24:27], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[140:141], v[204:205], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[142:143], v[206:207], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[136:137], v[216:217], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[138:139], v[218:219], v[134:137]
  buffer_load_dwordx4 acc[60:63], v51, s[24:27], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[140:141], v[220:221], v[134:137]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[142:143], v[222:223], v[134:137]
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[152:153], v[200:201], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[154:155], v[202:203], v[138:141]
  buffer_load_dwordx4 acc[72:75], v52, s[24:27], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[156:157], v[204:205], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[158:159], v[206:207], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[152:153], v[216:217], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[154:155], v[218:219], v[142:145]
  buffer_load_dwordx4 acc[76:79], v52, s[24:27], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[156:157], v[220:221], v[142:145]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[158:159], v[222:223], v[142:145]
  v_mul_f32_dpp v62, v24, v17 row_newbcast:4
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[66:67], v[106:107], v[62:63], v[66:67]
  v_pk_fma_f32 v[68:69], v[108:109], v[62:63], v[68:69]
  v_mul_f32_dpp v62, v24, v17 row_newbcast:5
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[74:75], v[114:115], v[62:63], v[74:75]
  v_pk_fma_f32 v[76:77], v[116:117], v[62:63], v[76:77]
  v_pk_fma_f32 v[82:83], v[122:123], v[62:63], v[82:83]
  v_pk_fma_f32 v[84:85], v[124:125], v[62:63], v[84:85]
  v_mul_f32_dpp v62, v24, v17 row_newbcast:6
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[90:91], v[130:131], v[62:63], v[90:91]
  v_pk_fma_f32 v[92:93], v[132:133], v[62:63], v[92:93]
  v_pk_fma_f32 v[98:99], v[138:139], v[62:63], v[98:99]
  v_pk_fma_f32 v[100:101], v[140:141], v[62:63], v[100:101]
  v_mul_f32_dpp v62, v24, v18 row_newbcast:4
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[70:71], v[110:111], v[62:63], v[70:71]
  v_pk_fma_f32 v[72:73], v[112:113], v[62:63], v[72:73]
  v_mul_f32_dpp v62, v24, v18 row_newbcast:5
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[78:79], v[118:119], v[62:63], v[78:79]
  v_pk_fma_f32 v[80:81], v[120:121], v[62:63], v[80:81]
  v_pk_fma_f32 v[86:87], v[126:127], v[62:63], v[86:87]
  v_pk_fma_f32 v[88:89], v[128:129], v[62:63], v[88:89]
  v_mul_f32_dpp v62, v24, v18 row_newbcast:6
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[94:95], v[134:135], v[62:63], v[94:95]
  v_pk_fma_f32 v[96:97], v[136:137], v[62:63], v[96:97]
  v_pk_fma_f32 v[102:103], v[142:143], v[62:63], v[102:103]
  v_pk_fma_f32 v[104:105], v[144:145], v[62:63], v[104:105]
  s_add_u32 s60, 0x200, s80
  s_cmp_lt_u32 s60, s81
  s_cselect_b32 s57, s57, 0x0
  s_cselect_b32 s3, s3, 0x0
  s_add_u32 s60, 0x200, s80
  s_cmp_lt_u32 s60, s81
  s_cselect_b32 s58, s58, 0x0
  s_add_u32 s20, s20, s57
  s_addc_u32 s21, s21, 0x0
  s_add_u32 s28, s28, s3
  s_addc_u32 s29, s29, 0x0
  s_add_u32 s24, s24, s58
  s_addc_u32 s25, s25, 0x0
  s_add_u32 s92, s92, s90
  s_addc_u32 s93, s93, 0x0
  s_addk_i32 s80, 256
  s_cmp_lt_i32 s80, s81
  s_cbranch_scc0 label_actv_pi2
  s_waitcnt vmcnt(12) & lgkmcnt(0)
  s_barrier
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[0:1], v[224:225], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[2:3], v[226:227], v[106:109]
  buffer_load_dwordx4 acc[80:83], v48, s[92:95], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[4:5], v[228:229], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[6:7], v[230:231], v[106:109]
  buffer_load_dword v40, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x100, s50
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[0:1], v[240:241], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[2:3], v[242:243], v[110:113]
  buffer_load_dwordx4 acc[84:87], v48, s[92:95], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[4:5], v[244:245], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[6:7], v[246:247], v[110:113]
  buffer_load_dword v41, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x200, s50
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[16:17], v[224:225], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[18:19], v[226:227], v[114:117]
  buffer_load_dwordx4 acc[96:99], v49, s[92:95], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[20:21], v[228:229], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[22:23], v[230:231], v[114:117]
  buffer_load_dword v42, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x300, s50
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[16:17], v[240:241], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[18:19], v[242:243], v[118:121]
  buffer_load_dwordx4 acc[100:103], v49, s[92:95], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[20:21], v[244:245], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[22:23], v[246:247], v[118:121]
  buffer_load_dword v43, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x400, s50
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[32:33], v[224:225], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[34:35], v[226:227], v[122:125]
  buffer_load_dwordx4 acc[112:115], v50, s[92:95], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[36:37], v[228:229], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[38:39], v[230:231], v[122:125]
  buffer_load_dword v44, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x500, s50
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[32:33], v[240:241], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[34:35], v[242:243], v[126:129]
  buffer_load_dwordx4 acc[116:119], v50, s[92:95], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[36:37], v[244:245], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[38:39], v[246:247], v[126:129]
  buffer_load_dword v45, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x600, s50
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[48:49], v[224:225], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[50:51], v[226:227], v[130:133]
  buffer_load_dwordx4 acc[128:131], v51, s[92:95], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[52:53], v[228:229], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[54:55], v[230:231], v[130:133]
  buffer_load_dword v46, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x700, s50
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[48:49], v[240:241], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[50:51], v[242:243], v[134:137]
  buffer_load_dwordx4 acc[132:135], v51, s[92:95], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[52:53], v[244:245], v[134:137]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[54:55], v[246:247], v[134:137]
  buffer_load_dword v47, s[20:23], 0x0 offen lds
  s_add_u32 m0, s50, s76
  s_waitcnt vmcnt(26)
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[64:65], v[224:225], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[66:67], v[226:227], v[138:141]
  buffer_load_dwordx4 acc[144:147], v52, s[92:95], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[68:69], v[228:229], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[70:71], v[230:231], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[64:65], v[240:241], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[66:67], v[242:243], v[142:145]
  buffer_load_dwordx4 acc[148:151], v52, s[92:95], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[68:69], v[244:245], v[142:145]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[70:71], v[246:247], v[142:145]
  buffer_load_dword v7, s[28:31], 0x0 offen lds
  s_add_u32 m0, 0x0, s51
  buffer_load_dword v24, v13, s[32:35], 0x0 offen
  v_mul_f32_dpp v62, v23, v19 row_newbcast:0
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[146:147], v[106:107], v[62:63], v[146:147]
  v_pk_fma_f32 v[148:149], v[108:109], v[62:63], v[148:149]
  v_mul_f32_dpp v62, v23, v19 row_newbcast:1
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[154:155], v[114:115], v[62:63], v[154:155]
  v_pk_fma_f32 v[156:157], v[116:117], v[62:63], v[156:157]
  v_pk_fma_f32 v[162:163], v[122:123], v[62:63], v[162:163]
  v_pk_fma_f32 v[164:165], v[124:125], v[62:63], v[164:165]
  v_mul_f32_dpp v62, v23, v19 row_newbcast:2
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[170:171], v[130:131], v[62:63], v[170:171]
  v_pk_fma_f32 v[172:173], v[132:133], v[62:63], v[172:173]
  v_pk_fma_f32 v[178:179], v[138:139], v[62:63], v[178:179]
  v_pk_fma_f32 v[180:181], v[140:141], v[62:63], v[180:181]
  v_mul_f32_dpp v62, v23, v20 row_newbcast:0
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[150:151], v[110:111], v[62:63], v[150:151]
  v_pk_fma_f32 v[152:153], v[112:113], v[62:63], v[152:153]
  v_mul_f32_dpp v62, v23, v20 row_newbcast:1
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[158:159], v[118:119], v[62:63], v[158:159]
  v_pk_fma_f32 v[160:161], v[120:121], v[62:63], v[160:161]
  v_pk_fma_f32 v[166:167], v[126:127], v[62:63], v[166:167]
  v_pk_fma_f32 v[168:169], v[128:129], v[62:63], v[168:169]
  v_mul_f32_dpp v62, v23, v20 row_newbcast:2
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[174:175], v[134:135], v[62:63], v[174:175]
  v_pk_fma_f32 v[176:177], v[136:137], v[62:63], v[176:177]
  v_pk_fma_f32 v[182:183], v[142:143], v[62:63], v[182:183]
  v_pk_fma_f32 v[184:185], v[144:145], v[62:63], v[184:185]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[8:9], v[232:233], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[10:11], v[234:235], v[106:109]
  buffer_load_dwordx4 acc[88:91], v48, s[92:95], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[12:13], v[236:237], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[14:15], v[238:239], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[8:9], v[248:249], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[10:11], v[250:251], v[110:113]
  buffer_load_dwordx4 acc[92:95], v48, s[92:95], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[12:13], v[252:253], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[14:15], v[254:255], v[110:113]
  s_waitcnt vmcnt(26)
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[24:25], v[232:233], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[26:27], v[234:235], v[114:117]
  buffer_load_dwordx4 acc[104:107], v49, s[92:95], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[28:29], v[236:237], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[30:31], v[238:239], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[24:25], v[248:249], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[26:27], v[250:251], v[118:121]
  buffer_load_dwordx4 acc[108:111], v49, s[92:95], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[28:29], v[252:253], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[30:31], v[254:255], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[40:41], v[232:233], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[42:43], v[234:235], v[122:125]
  buffer_load_dwordx4 acc[120:123], v50, s[92:95], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[44:45], v[236:237], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[46:47], v[238:239], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[40:41], v[248:249], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[42:43], v[250:251], v[126:129]
  buffer_load_dwordx4 acc[124:127], v50, s[92:95], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[44:45], v[252:253], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[46:47], v[254:255], v[126:129]
  s_waitcnt vmcnt(26)
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[56:57], v[232:233], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[58:59], v[234:235], v[130:133]
  buffer_load_dwordx4 acc[136:139], v51, s[92:95], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[60:61], v[236:237], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[62:63], v[238:239], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[56:57], v[248:249], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[58:59], v[250:251], v[134:137]
  buffer_load_dwordx4 acc[140:143], v51, s[92:95], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[60:61], v[252:253], v[134:137]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[62:63], v[254:255], v[134:137]
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[72:73], v[232:233], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[74:75], v[234:235], v[138:141]
  buffer_load_dwordx4 acc[152:155], v52, s[92:95], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[76:77], v[236:237], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[78:79], v[238:239], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[72:73], v[248:249], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[74:75], v[250:251], v[142:145]
  buffer_load_dwordx4 acc[156:159], v52, s[92:95], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[76:77], v[252:253], v[142:145]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[78:79], v[254:255], v[142:145]
  v_mul_f32_dpp v62, v23, v21 row_newbcast:4
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[146:147], v[106:107], v[62:63], v[146:147]
  v_pk_fma_f32 v[148:149], v[108:109], v[62:63], v[148:149]
  v_mul_f32_dpp v62, v23, v21 row_newbcast:5
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[154:155], v[114:115], v[62:63], v[154:155]
  v_pk_fma_f32 v[156:157], v[116:117], v[62:63], v[156:157]
  v_pk_fma_f32 v[162:163], v[122:123], v[62:63], v[162:163]
  v_pk_fma_f32 v[164:165], v[124:125], v[62:63], v[164:165]
  v_mul_f32_dpp v62, v23, v21 row_newbcast:6
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[170:171], v[130:131], v[62:63], v[170:171]
  v_pk_fma_f32 v[172:173], v[132:133], v[62:63], v[172:173]
  v_pk_fma_f32 v[178:179], v[138:139], v[62:63], v[178:179]
  v_pk_fma_f32 v[180:181], v[140:141], v[62:63], v[180:181]
  v_mul_f32_dpp v62, v23, v22 row_newbcast:4
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[150:151], v[110:111], v[62:63], v[150:151]
  v_pk_fma_f32 v[152:153], v[112:113], v[62:63], v[152:153]
  v_mul_f32_dpp v62, v23, v22 row_newbcast:5
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[158:159], v[118:119], v[62:63], v[158:159]
  v_pk_fma_f32 v[160:161], v[120:121], v[62:63], v[160:161]
  v_pk_fma_f32 v[166:167], v[126:127], v[62:63], v[166:167]
  v_pk_fma_f32 v[168:169], v[128:129], v[62:63], v[168:169]
  v_mul_f32_dpp v62, v23, v22 row_newbcast:6
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[174:175], v[134:135], v[62:63], v[174:175]
  v_pk_fma_f32 v[176:177], v[136:137], v[62:63], v[176:177]
  v_pk_fma_f32 v[182:183], v[142:143], v[62:63], v[182:183]
  v_pk_fma_f32 v[184:185], v[144:145], v[62:63], v[184:185]
  s_add_u32 s60, 0x100, s80
  s_cmp_lt_u32 s60, s81
  s_cselect_b32 s4, s4, 0x0
  s_add_u32 s32, s32, s4
  s_addc_u32 s33, s33, 0x0
  s_waitcnt vmcnt(12)
  s_barrier
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[80:81], v[224:225], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[82:83], v[226:227], v[106:109]
  buffer_load_dwordx4 acc[0:3], v48, s[24:27], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[84:85], v[228:229], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[86:87], v[230:231], v[106:109]
  buffer_load_dword v23, v11, s[32:35], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[80:81], v[240:241], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[82:83], v[242:243], v[110:113]
  buffer_load_dwordx4 acc[4:7], v48, s[24:27], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[84:85], v[244:245], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[86:87], v[246:247], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[96:97], v[224:225], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[98:99], v[226:227], v[114:117]
  buffer_load_dwordx4 acc[16:19], v49, s[24:27], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[100:101], v[228:229], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[102:103], v[230:231], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[96:97], v[240:241], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[98:99], v[242:243], v[118:121]
  buffer_load_dwordx4 acc[20:23], v49, s[24:27], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[100:101], v[244:245], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[102:103], v[246:247], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[112:113], v[224:225], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[114:115], v[226:227], v[122:125]
  buffer_load_dwordx4 acc[32:35], v50, s[24:27], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[116:117], v[228:229], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[118:119], v[230:231], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[112:113], v[240:241], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[114:115], v[242:243], v[126:129]
  buffer_load_dwordx4 acc[36:39], v50, s[24:27], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[116:117], v[244:245], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[118:119], v[246:247], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[128:129], v[224:225], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[130:131], v[226:227], v[130:133]
  buffer_load_dwordx4 acc[48:51], v51, s[24:27], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[132:133], v[228:229], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[134:135], v[230:231], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[128:129], v[240:241], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[130:131], v[242:243], v[134:137]
  buffer_load_dwordx4 acc[52:55], v51, s[24:27], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[132:133], v[244:245], v[134:137]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[134:135], v[246:247], v[134:137]
  s_waitcnt vmcnt(17)
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[144:145], v[224:225], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[146:147], v[226:227], v[138:141]
  buffer_load_dwordx4 acc[64:67], v52, s[24:27], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[148:149], v[228:229], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[150:151], v[230:231], v[138:141]
  ds_read_b128 v[192:195], v2 offset:0
  ds_read_b32 v15, v3 offset:8320
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[144:145], v[240:241], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[146:147], v[242:243], v[142:145]
  buffer_load_dwordx4 acc[68:71], v52, s[24:27], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[148:149], v[244:245], v[142:145]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[150:151], v[246:247], v[142:145]
  ds_read_b128 v[196:199], v2 offset:64
  ds_read_b32 v16, v3 offset:8576
  v_mul_f32_dpp v62, v24, v19 row_newbcast:0
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[66:67], v[106:107], v[62:63], v[66:67]
  v_pk_fma_f32 v[68:69], v[108:109], v[62:63], v[68:69]
  v_mul_f32_dpp v62, v24, v19 row_newbcast:1
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[74:75], v[114:115], v[62:63], v[74:75]
  v_pk_fma_f32 v[76:77], v[116:117], v[62:63], v[76:77]
  v_pk_fma_f32 v[82:83], v[122:123], v[62:63], v[82:83]
  v_pk_fma_f32 v[84:85], v[124:125], v[62:63], v[84:85]
  v_mul_f32_dpp v62, v24, v19 row_newbcast:2
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[90:91], v[130:131], v[62:63], v[90:91]
  v_pk_fma_f32 v[92:93], v[132:133], v[62:63], v[92:93]
  v_pk_fma_f32 v[98:99], v[138:139], v[62:63], v[98:99]
  v_pk_fma_f32 v[100:101], v[140:141], v[62:63], v[100:101]
  v_mul_f32_dpp v62, v24, v20 row_newbcast:0
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[70:71], v[110:111], v[62:63], v[70:71]
  v_pk_fma_f32 v[72:73], v[112:113], v[62:63], v[72:73]
  v_mul_f32_dpp v62, v24, v20 row_newbcast:1
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[78:79], v[118:119], v[62:63], v[78:79]
  v_pk_fma_f32 v[80:81], v[120:121], v[62:63], v[80:81]
  v_pk_fma_f32 v[86:87], v[126:127], v[62:63], v[86:87]
  v_pk_fma_f32 v[88:89], v[128:129], v[62:63], v[88:89]
  v_mul_f32_dpp v62, v24, v20 row_newbcast:2
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[94:95], v[134:135], v[62:63], v[94:95]
  v_pk_fma_f32 v[96:97], v[136:137], v[62:63], v[96:97]
  v_pk_fma_f32 v[102:103], v[142:143], v[62:63], v[102:103]
  v_pk_fma_f32 v[104:105], v[144:145], v[62:63], v[104:105]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[88:89], v[232:233], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[90:91], v[234:235], v[106:109]
  buffer_load_dwordx4 acc[8:11], v48, s[24:27], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[92:93], v[236:237], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[94:95], v[238:239], v[106:109]
  ds_read_b128 v[200:203], v2 offset:128
  ds_read_b32 v17, v3 offset:8832
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[88:89], v[248:249], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[90:91], v[250:251], v[110:113]
  buffer_load_dwordx4 acc[12:15], v48, s[24:27], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[92:93], v[252:253], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[94:95], v[254:255], v[110:113]
  ds_read_b128 v[204:207], v2 offset:192
  ds_read_b32 v18, v3 offset:9088
  s_waitcnt vmcnt(17)
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[104:105], v[232:233], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[106:107], v[234:235], v[114:117]
  buffer_load_dwordx4 acc[24:27], v49, s[24:27], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[108:109], v[236:237], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[110:111], v[238:239], v[114:117]
  ds_read_b128 v[208:211], v2 offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[104:105], v[248:249], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[106:107], v[250:251], v[118:121]
  buffer_load_dwordx4 acc[28:31], v49, s[24:27], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[108:109], v[252:253], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[110:111], v[254:255], v[118:121]
  ds_read_b128 v[212:215], v2 offset:1088
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[120:121], v[232:233], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[122:123], v[234:235], v[122:125]
  buffer_load_dwordx4 acc[40:43], v50, s[24:27], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[124:125], v[236:237], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[126:127], v[238:239], v[122:125]
  ds_read_b128 v[216:219], v2 offset:1152
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[120:121], v[248:249], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[122:123], v[250:251], v[126:129]
  buffer_load_dwordx4 acc[44:47], v50, s[24:27], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[124:125], v[252:253], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[126:127], v[254:255], v[126:129]
  ds_read_b128 v[220:223], v2 offset:1216
  s_waitcnt vmcnt(17)
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[136:137], v[232:233], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[138:139], v[234:235], v[130:133]
  buffer_load_dwordx4 acc[56:59], v51, s[24:27], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[140:141], v[236:237], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[142:143], v[238:239], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[136:137], v[248:249], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[138:139], v[250:251], v[134:137]
  buffer_load_dwordx4 acc[60:63], v51, s[24:27], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[140:141], v[252:253], v[134:137]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[142:143], v[254:255], v[134:137]
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[152:153], v[232:233], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[154:155], v[234:235], v[138:141]
  buffer_load_dwordx4 acc[72:75], v52, s[24:27], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[156:157], v[236:237], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[158:159], v[238:239], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[152:153], v[248:249], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[154:155], v[250:251], v[142:145]
  buffer_load_dwordx4 acc[76:79], v52, s[24:27], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[156:157], v[252:253], v[142:145]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[158:159], v[254:255], v[142:145]
  v_mul_f32_dpp v62, v24, v21 row_newbcast:4
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[66:67], v[106:107], v[62:63], v[66:67]
  v_pk_fma_f32 v[68:69], v[108:109], v[62:63], v[68:69]
  v_mul_f32_dpp v62, v24, v21 row_newbcast:5
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[74:75], v[114:115], v[62:63], v[74:75]
  v_pk_fma_f32 v[76:77], v[116:117], v[62:63], v[76:77]
  v_pk_fma_f32 v[82:83], v[122:123], v[62:63], v[82:83]
  v_pk_fma_f32 v[84:85], v[124:125], v[62:63], v[84:85]
  v_mul_f32_dpp v62, v24, v21 row_newbcast:6
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[90:91], v[130:131], v[62:63], v[90:91]
  v_pk_fma_f32 v[92:93], v[132:133], v[62:63], v[92:93]
  v_pk_fma_f32 v[98:99], v[138:139], v[62:63], v[98:99]
  v_pk_fma_f32 v[100:101], v[140:141], v[62:63], v[100:101]
  v_mul_f32_dpp v62, v24, v22 row_newbcast:4
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[70:71], v[110:111], v[62:63], v[70:71]
  v_pk_fma_f32 v[72:73], v[112:113], v[62:63], v[72:73]
  v_mul_f32_dpp v62, v24, v22 row_newbcast:5
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[78:79], v[118:119], v[62:63], v[78:79]
  v_pk_fma_f32 v[80:81], v[120:121], v[62:63], v[80:81]
  v_pk_fma_f32 v[86:87], v[126:127], v[62:63], v[86:87]
  v_pk_fma_f32 v[88:89], v[128:129], v[62:63], v[88:89]
  v_mul_f32_dpp v62, v24, v22 row_newbcast:6
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[94:95], v[134:135], v[62:63], v[94:95]
  v_pk_fma_f32 v[96:97], v[136:137], v[62:63], v[96:97]
  v_pk_fma_f32 v[102:103], v[142:143], v[62:63], v[102:103]
  v_pk_fma_f32 v[104:105], v[144:145], v[62:63], v[104:105]
  s_add_u32 s60, 0x200, s80
  s_cmp_lt_u32 s60, s81
  s_cselect_b32 s57, s57, 0x0
  s_cselect_b32 s3, s3, 0x0
  s_add_u32 s60, 0x200, s80
  s_cmp_lt_u32 s60, s81
  s_cselect_b32 s58, s58, 0x0
  s_add_u32 s20, s20, s57
  s_addc_u32 s21, s21, 0x0
  s_add_u32 s28, s28, s3
  s_addc_u32 s29, s29, 0x0
  s_add_u32 s24, s24, s58
  s_addc_u32 s25, s25, 0x0
  s_add_u32 s92, s92, s90
  s_addc_u32 s93, s93, 0x0
  s_addk_i32 s80, 256
  s_cmp_lt_i32 s80, s81
  s_cbranch_scc0 label_actv_pi2
  s_branch label_gemm0_pi2
  label_actv_pi2:
  s_mov_b32 s36, 0xffffffff
  s_mov_b32 s37, 0xffffffff
  s_mov_b64 s[60:61], 0x0
  s_cmp_lt_u32 s82, s66
  s_cselect_b64 s[20:21], s[36:37], s[60:61]
  s_cmp_lt_u32 s83, s66
  s_cselect_b64 s[22:23], s[36:37], s[60:61]
  s_cmp_lt_u32 s84, s66
  s_cselect_b64 s[24:25], s[36:37], s[60:61]
  s_cmp_lt_u32 s85, s66
  s_cselect_b64 s[26:27], s[36:37], s[60:61]
  s_cmp_lt_u32 s86, s66
  s_cselect_b64 s[28:29], s[36:37], s[60:61]
  s_cmp_lt_u32 s87, s66
  s_cselect_b64 s[30:31], s[36:37], s[60:61]
  s_cmp_lt_u32 s88, s66
  s_cselect_b64 s[32:33], s[36:37], s[60:61]
  s_cmp_lt_u32 s89, s66
  s_cselect_b64 s[34:35], s[36:37], s[60:61]
  s_waitcnt vmcnt(16)
  buffer_load_dwordx4 acc[0:3], v53, s[12:15], 0x0 offen
  v_mul_f32_e64 v62, neg(v146), s6
  v_mul_f32_e64 v63, neg(v147), s6
  v_mul_f32_e64 v64, neg(v148), s6
  v_mul_f32_e64 v65, neg(v149), s6
  v_exp_f32 v62, v62
  v_exp_f32 v63, v63
  v_exp_f32 v64, v64
  v_exp_f32 v65, v65
  buffer_load_dwordx4 acc[4:7], v54, s[12:15], 0x0 offen
  v_add_f32_sdwa v62, v62, 1.0
  v_add_f32_sdwa v63, v63, 1.0
  v_add_f32_sdwa v64, v64, 1.0
  v_add_f32_sdwa v65, v65, 1.0
  v_rcp_f32 v62, v62
  v_rcp_f32 v63, v63
  v_rcp_f32 v64, v64
  v_rcp_f32 v65, v65
  v_mul_f32 v146, v146, v62
  v_mul_f32 v147, v147, v63
  v_mul_f32 v148, v148, v64
  v_mul_f32 v149, v149, v65
  v_mul_f32 v146, v146, v66
  v_mul_f32 v147, v147, v67
  v_mul_f32 v148, v148, v68
  v_mul_f32 v149, v149, v69
  buffer_load_dwordx4 acc[8:11], v55, s[12:15], 0x0 offen
  v_mul_f32_e64 v62, neg(v150), s6
  v_mul_f32_e64 v63, neg(v151), s6
  v_mul_f32_e64 v64, neg(v152), s6
  v_mul_f32_e64 v65, neg(v153), s6
  v_exp_f32 v62, v62
  v_exp_f32 v63, v63
  v_exp_f32 v64, v64
  v_exp_f32 v65, v65
  buffer_load_dwordx4 acc[12:15], v56, s[12:15], 0x0 offen
  s_add_u32 s12, s12, s78
  s_addc_u32 s13, s13, 0x0
  v_add_f32_sdwa v62, v62, 1.0
  v_add_f32_sdwa v63, v63, 1.0
  v_add_f32_sdwa v64, v64, 1.0
  v_add_f32_sdwa v65, v65, 1.0
  v_rcp_f32 v62, v62
  v_rcp_f32 v63, v63
  v_rcp_f32 v64, v64
  v_rcp_f32 v65, v65
  v_mul_f32 v150, v150, v62
  v_mul_f32 v151, v151, v63
  v_mul_f32 v152, v152, v64
  v_mul_f32 v153, v153, v65
  v_mul_f32 v150, v150, v70
  v_mul_f32 v151, v151, v71
  v_mul_f32 v152, v152, v72
  v_mul_f32 v153, v153, v73
  s_waitcnt vmcnt(16)
  buffer_load_dwordx4 acc[16:19], v53, s[12:15], 0x0 offen
  v_mul_f32_e64 v62, neg(v154), s6
  v_mul_f32_e64 v63, neg(v155), s6
  v_mul_f32_e64 v64, neg(v156), s6
  v_mul_f32_e64 v65, neg(v157), s6
  v_exp_f32 v62, v62
  v_exp_f32 v63, v63
  v_exp_f32 v64, v64
  v_exp_f32 v65, v65
  buffer_load_dwordx4 acc[20:23], v54, s[12:15], 0x0 offen
  v_add_f32_sdwa v62, v62, 1.0
  v_add_f32_sdwa v63, v63, 1.0
  v_add_f32_sdwa v64, v64, 1.0
  v_add_f32_sdwa v65, v65, 1.0
  v_rcp_f32 v62, v62
  v_rcp_f32 v63, v63
  v_rcp_f32 v64, v64
  v_rcp_f32 v65, v65
  v_mul_f32 v154, v154, v62
  v_mul_f32 v155, v155, v63
  v_mul_f32 v156, v156, v64
  v_mul_f32 v157, v157, v65
  v_mul_f32 v154, v154, v74
  v_mul_f32 v155, v155, v75
  v_mul_f32 v156, v156, v76
  v_mul_f32 v157, v157, v77
  buffer_load_dwordx4 acc[24:27], v55, s[12:15], 0x0 offen
  v_mul_f32_e64 v62, neg(v158), s6
  v_mul_f32_e64 v63, neg(v159), s6
  v_mul_f32_e64 v64, neg(v160), s6
  v_mul_f32_e64 v65, neg(v161), s6
  v_exp_f32 v62, v62
  v_exp_f32 v63, v63
  v_exp_f32 v64, v64
  v_exp_f32 v65, v65
  buffer_load_dwordx4 acc[28:31], v56, s[12:15], 0x0 offen
  s_add_u32 s12, s12, s78
  s_addc_u32 s13, s13, 0x0
  v_add_f32_sdwa v62, v62, 1.0
  v_add_f32_sdwa v63, v63, 1.0
  v_add_f32_sdwa v64, v64, 1.0
  v_add_f32_sdwa v65, v65, 1.0
  v_rcp_f32 v62, v62
  v_rcp_f32 v63, v63
  v_rcp_f32 v64, v64
  v_rcp_f32 v65, v65
  v_mul_f32 v158, v158, v62
  v_mul_f32 v159, v159, v63
  v_mul_f32 v160, v160, v64
  v_mul_f32 v161, v161, v65
  v_mul_f32 v158, v158, v78
  v_mul_f32 v159, v159, v79
  v_mul_f32 v160, v160, v80
  v_mul_f32 v161, v161, v81
  s_waitcnt vmcnt(16)
  buffer_load_dwordx4 acc[32:35], v53, s[12:15], 0x0 offen
  v_mul_f32_e64 v62, neg(v162), s6
  v_mul_f32_e64 v63, neg(v163), s6
  v_mul_f32_e64 v64, neg(v164), s6
  v_mul_f32_e64 v65, neg(v165), s6
  v_exp_f32 v62, v62
  v_exp_f32 v63, v63
  v_exp_f32 v64, v64
  v_exp_f32 v65, v65
  buffer_load_dwordx4 acc[36:39], v54, s[12:15], 0x0 offen
  v_add_f32_sdwa v62, v62, 1.0
  v_add_f32_sdwa v63, v63, 1.0
  v_add_f32_sdwa v64, v64, 1.0
  v_add_f32_sdwa v65, v65, 1.0
  v_rcp_f32 v62, v62
  v_rcp_f32 v63, v63
  v_rcp_f32 v64, v64
  v_rcp_f32 v65, v65
  v_mul_f32 v162, v162, v62
  v_mul_f32 v163, v163, v63
  v_mul_f32 v164, v164, v64
  v_mul_f32 v165, v165, v65
  v_mul_f32 v162, v162, v82
  v_mul_f32 v163, v163, v83
  v_mul_f32 v164, v164, v84
  v_mul_f32 v165, v165, v85
  buffer_load_dwordx4 acc[40:43], v55, s[12:15], 0x0 offen
  v_mul_f32_e64 v62, neg(v166), s6
  v_mul_f32_e64 v63, neg(v167), s6
  v_mul_f32_e64 v64, neg(v168), s6
  v_mul_f32_e64 v65, neg(v169), s6
  v_exp_f32 v62, v62
  v_exp_f32 v63, v63
  v_exp_f32 v64, v64
  v_exp_f32 v65, v65
  buffer_load_dwordx4 acc[44:47], v56, s[12:15], 0x0 offen
  s_add_u32 s12, s12, s78
  s_addc_u32 s13, s13, 0x0
  v_add_f32_sdwa v62, v62, 1.0
  v_add_f32_sdwa v63, v63, 1.0
  v_add_f32_sdwa v64, v64, 1.0
  v_add_f32_sdwa v65, v65, 1.0
  v_rcp_f32 v62, v62
  v_rcp_f32 v63, v63
  v_rcp_f32 v64, v64
  v_rcp_f32 v65, v65
  v_mul_f32 v166, v166, v62
  v_mul_f32 v167, v167, v63
  v_mul_f32 v168, v168, v64
  v_mul_f32 v169, v169, v65
  v_mul_f32 v166, v166, v86
  v_mul_f32 v167, v167, v87
  v_mul_f32 v168, v168, v88
  v_mul_f32 v169, v169, v89
  s_waitcnt vmcnt(16)
  buffer_load_dwordx4 acc[48:51], v53, s[12:15], 0x0 offen
  v_mul_f32_e64 v62, neg(v170), s6
  v_mul_f32_e64 v63, neg(v171), s6
  v_mul_f32_e64 v64, neg(v172), s6
  v_mul_f32_e64 v65, neg(v173), s6
  v_exp_f32 v62, v62
  v_exp_f32 v63, v63
  v_exp_f32 v64, v64
  v_exp_f32 v65, v65
  buffer_load_dwordx4 acc[52:55], v54, s[12:15], 0x0 offen
  v_add_f32_sdwa v62, v62, 1.0
  v_add_f32_sdwa v63, v63, 1.0
  v_add_f32_sdwa v64, v64, 1.0
  v_add_f32_sdwa v65, v65, 1.0
  v_rcp_f32 v62, v62
  v_rcp_f32 v63, v63
  v_rcp_f32 v64, v64
  v_rcp_f32 v65, v65
  v_mul_f32 v170, v170, v62
  v_mul_f32 v171, v171, v63
  v_mul_f32 v172, v172, v64
  v_mul_f32 v173, v173, v65
  v_mul_f32 v170, v170, v90
  v_mul_f32 v171, v171, v91
  v_mul_f32 v172, v172, v92
  v_mul_f32 v173, v173, v93
  buffer_load_dwordx4 acc[56:59], v55, s[12:15], 0x0 offen
  v_mul_f32_e64 v62, neg(v174), s6
  v_mul_f32_e64 v63, neg(v175), s6
  v_mul_f32_e64 v64, neg(v176), s6
  v_mul_f32_e64 v65, neg(v177), s6
  v_exp_f32 v62, v62
  v_exp_f32 v63, v63
  v_exp_f32 v64, v64
  v_exp_f32 v65, v65
  buffer_load_dwordx4 acc[60:63], v56, s[12:15], 0x0 offen
  s_add_u32 s12, s12, s78
  s_addc_u32 s13, s13, 0x0
  v_add_f32_sdwa v62, v62, 1.0
  v_add_f32_sdwa v63, v63, 1.0
  v_add_f32_sdwa v64, v64, 1.0
  v_add_f32_sdwa v65, v65, 1.0
  v_rcp_f32 v62, v62
  v_rcp_f32 v63, v63
  v_rcp_f32 v64, v64
  v_rcp_f32 v65, v65
  v_mul_f32 v174, v174, v62
  v_mul_f32 v175, v175, v63
  v_mul_f32 v176, v176, v64
  v_mul_f32 v177, v177, v65
  v_mul_f32 v174, v174, v94
  v_mul_f32 v175, v175, v95
  v_mul_f32 v176, v176, v96
  v_mul_f32 v177, v177, v97
  s_waitcnt vmcnt(16)
  buffer_load_dwordx4 acc[64:67], v53, s[12:15], 0x0 offen
  v_mul_f32_e64 v62, neg(v178), s6
  v_mul_f32_e64 v63, neg(v179), s6
  v_mul_f32_e64 v64, neg(v180), s6
  v_mul_f32_e64 v65, neg(v181), s6
  v_exp_f32 v62, v62
  v_exp_f32 v63, v63
  v_exp_f32 v64, v64
  v_exp_f32 v65, v65
  buffer_load_dwordx4 acc[68:71], v54, s[12:15], 0x0 offen
  v_add_f32_sdwa v62, v62, 1.0
  v_add_f32_sdwa v63, v63, 1.0
  v_add_f32_sdwa v64, v64, 1.0
  v_add_f32_sdwa v65, v65, 1.0
  v_rcp_f32 v62, v62
  v_rcp_f32 v63, v63
  v_rcp_f32 v64, v64
  v_rcp_f32 v65, v65
  v_mul_f32 v178, v178, v62
  v_mul_f32 v179, v179, v63
  v_mul_f32 v180, v180, v64
  v_mul_f32 v181, v181, v65
  v_mul_f32 v178, v178, v98
  v_mul_f32 v179, v179, v99
  v_mul_f32 v180, v180, v100
  v_mul_f32 v181, v181, v101
  buffer_load_dwordx4 acc[72:75], v55, s[12:15], 0x0 offen
  v_mul_f32_e64 v62, neg(v182), s6
  v_mul_f32_e64 v63, neg(v183), s6
  v_mul_f32_e64 v64, neg(v184), s6
  v_mul_f32_e64 v65, neg(v185), s6
  v_exp_f32 v62, v62
  v_exp_f32 v63, v63
  v_exp_f32 v64, v64
  v_exp_f32 v65, v65
  buffer_load_dwordx4 acc[76:79], v56, s[12:15], 0x0 offen
  v_add_f32_sdwa v62, v62, 1.0
  v_add_f32_sdwa v63, v63, 1.0
  v_add_f32_sdwa v64, v64, 1.0
  v_add_f32_sdwa v65, v65, 1.0
  v_rcp_f32 v62, v62
  v_rcp_f32 v63, v63
  v_rcp_f32 v64, v64
  v_rcp_f32 v65, v65
  v_mul_f32 v182, v182, v62
  v_mul_f32 v183, v183, v63
  v_mul_f32 v184, v184, v64
  v_mul_f32 v185, v185, v65
  v_mul_f32 v182, v182, v102
  v_mul_f32 v183, v183, v103
  v_mul_f32 v184, v184, v104
  v_mul_f32 v185, v185, v105
  v_lshlrev_b32 v62, 0x2, v0
  s_mul_i32 s60, s82, s71
  v_add_u32_e64 v82, v62, s60
  v_mov_b32 v83, 0x0
  s_mul_i32 s60, s83, s71
  v_add_u32_e64 v84, v62, s60
  v_mov_b32 v85, 0x0
  s_mul_i32 s60, s84, s71
  v_add_u32_e64 v86, v62, s60
  v_mov_b32 v87, 0x0
  s_mul_i32 s60, s85, s71
  v_add_u32_e64 v88, v62, s60
  v_mov_b32 v89, 0x0
  s_mul_i32 s60, s86, s71
  v_add_u32_e64 v90, v62, s60
  v_mov_b32 v91, 0x0
  s_mul_i32 s60, s87, s71
  v_add_u32_e64 v92, v62, s60
  v_mov_b32 v93, 0x0
  s_mul_i32 s60, s88, s71
  v_add_u32_e64 v94, v62, s60
  v_mov_b32 v95, 0x0
  s_mul_i32 s60, s89, s71
  v_add_u32_e64 v96, v62, s60
  v_mov_b32 v97, 0x0
  buffer_load_dword v23, v6, s[16:19], 0x0 offen
  v_mov_b32 v28, 0x358637bd
  v_mov_b32 v29, 0x358637bd
  v_max3_f32 v28, abs(v146), abs(v147), v28
  v_max3_f32 v28, abs(v148), abs(v149), v28
  v_max3_f32 v29, abs(v150), abs(v151), v29
  v_max3_f32 v29, abs(v152), abs(v153), v29
  v_max3_f32 v28, abs(v154), abs(v155), v28
  v_max3_f32 v28, abs(v156), abs(v157), v28
  v_max3_f32 v29, abs(v158), abs(v159), v29
  v_max3_f32 v29, abs(v160), abs(v161), v29
  v_lshlrev_b32 v62, 0x3, v0
  s_mul_i32 s60, 0x200, s7
  v_add_u32 v62, s60, v62
  ds_write_b64 v62, v[28:29] offset:18688
  s_waitcnt lgkmcnt(0)
  s_barrier
  v_and_b32 v62, 0xf, v0
  v_lshlrev_b32 v62, 0x3, v62
  ds_read_b64 v[98:99], v62 offset:18688
  ds_read_b64 v[100:101], v62 offset:18816
  ds_read_b64 v[102:103], v62 offset:18944
  ds_read_b64 v[104:105], v62 offset:19072
  ds_read_b64 v[106:107], v62 offset:19200
  ds_read_b64 v[108:109], v62 offset:19328
  ds_read_b64 v[110:111], v62 offset:19456
  ds_read_b64 v[112:113], v62 offset:19584
  ds_read_b64 v[114:115], v62 offset:19712
  ds_read_b64 v[116:117], v62 offset:19840
  ds_read_b64 v[118:119], v62 offset:19968
  ds_read_b64 v[120:121], v62 offset:20096
  ds_read_b64 v[122:123], v62 offset:20224
  ds_read_b64 v[124:125], v62 offset:20352
  ds_read_b64 v[126:127], v62 offset:20480
  ds_read_b64 v[128:129], v62 offset:20608
  s_waitcnt lgkmcnt(0)
  v_max3_f32 v28, abs(v98), abs(v100), v28
  v_max3_f32 v29, abs(v99), abs(v101), v29
  v_max3_f32 v28, abs(v102), abs(v104), v28
  v_max3_f32 v29, abs(v103), abs(v105), v29
  v_max3_f32 v28, abs(v106), abs(v108), v28
  v_max3_f32 v29, abs(v107), abs(v109), v29
  v_max3_f32 v28, abs(v110), abs(v112), v28
  v_max3_f32 v29, abs(v111), abs(v113), v29
  v_max3_f32 v28, abs(v114), abs(v116), v28
  v_max3_f32 v29, abs(v115), abs(v117), v29
  v_max3_f32 v28, abs(v118), abs(v120), v28
  v_max3_f32 v29, abs(v119), abs(v121), v29
  v_max3_f32 v28, abs(v122), abs(v124), v28
  v_max3_f32 v29, abs(v123), abs(v125), v29
  v_max3_f32 v28, abs(v126), abs(v128), v28
  v_max3_f32 v29, abs(v127), abs(v129), v29
  v_rcp_f32 v28, v28
  v_rcp_f32 v29, v29
  v_mov_b32 v62, 0x43700000
  v_mul_f32 v28, v62, v28
  v_mul_f32 v29, v62, v29
  v_mul_f32 v146, v28, v146
  v_mul_f32 v147, v28, v147
  v_mul_f32 v148, v28, v148
  v_mul_f32 v149, v28, v149
  v_cvt_pk_fp8_f32 v146, v146, v147 op_sel:[0, 0, 0]
  v_cvt_pk_fp8_f32 v146, v148, v149 op_sel:[0, 0, 1]
  v_mul_f32 v150, v29, v150
  v_mul_f32 v151, v29, v151
  v_mul_f32 v152, v29, v152
  v_mul_f32 v153, v29, v153
  v_cvt_pk_fp8_f32 v147, v150, v151 op_sel:[0, 0, 0]
  v_cvt_pk_fp8_f32 v147, v152, v153 op_sel:[0, 0, 1]
  v_mul_f32 v154, v28, v154
  v_mul_f32 v155, v28, v155
  v_mul_f32 v156, v28, v156
  v_mul_f32 v157, v28, v157
  v_cvt_pk_fp8_f32 v148, v154, v155 op_sel:[0, 0, 0]
  v_cvt_pk_fp8_f32 v148, v156, v157 op_sel:[0, 0, 1]
  v_mul_f32 v158, v29, v158
  v_mul_f32 v159, v29, v159
  v_mul_f32 v160, v29, v160
  v_mul_f32 v161, v29, v161
  v_cvt_pk_fp8_f32 v149, v158, v159 op_sel:[0, 0, 0]
  v_cvt_pk_fp8_f32 v149, v160, v161 op_sel:[0, 0, 1]
  v_rcp_f32 v34, v28
  v_rcp_f32 v35, v29
  v_mov_b32 v30, 0x358637bd
  v_mov_b32 v31, 0x358637bd
  v_max3_f32 v30, abs(v162), abs(v163), v30
  v_max3_f32 v30, abs(v164), abs(v165), v30
  v_max3_f32 v31, abs(v166), abs(v167), v31
  v_max3_f32 v31, abs(v168), abs(v169), v31
  v_max3_f32 v30, abs(v170), abs(v171), v30
  v_max3_f32 v30, abs(v172), abs(v173), v30
  v_max3_f32 v31, abs(v174), abs(v175), v31
  v_max3_f32 v31, abs(v176), abs(v177), v31
  v_lshlrev_b32 v62, 0x3, v0
  s_mul_i32 s60, 0x200, s7
  v_add_u32 v62, s60, v62
  ds_write_b64 v62, v[30:31] offset:18688
  s_waitcnt lgkmcnt(0)
  s_barrier
  v_and_b32 v62, 0xf, v0
  v_lshlrev_b32 v62, 0x3, v62
  ds_read_b64 v[98:99], v62 offset:18688
  ds_read_b64 v[100:101], v62 offset:18816
  ds_read_b64 v[102:103], v62 offset:18944
  ds_read_b64 v[104:105], v62 offset:19072
  ds_read_b64 v[106:107], v62 offset:19200
  ds_read_b64 v[108:109], v62 offset:19328
  ds_read_b64 v[110:111], v62 offset:19456
  ds_read_b64 v[112:113], v62 offset:19584
  ds_read_b64 v[114:115], v62 offset:19712
  ds_read_b64 v[116:117], v62 offset:19840
  ds_read_b64 v[118:119], v62 offset:19968
  ds_read_b64 v[120:121], v62 offset:20096
  ds_read_b64 v[122:123], v62 offset:20224
  ds_read_b64 v[124:125], v62 offset:20352
  ds_read_b64 v[126:127], v62 offset:20480
  ds_read_b64 v[128:129], v62 offset:20608
  s_waitcnt lgkmcnt(0)
  v_max3_f32 v30, abs(v98), abs(v100), v30
  v_max3_f32 v31, abs(v99), abs(v101), v31
  v_max3_f32 v30, abs(v102), abs(v104), v30
  v_max3_f32 v31, abs(v103), abs(v105), v31
  v_max3_f32 v30, abs(v106), abs(v108), v30
  v_max3_f32 v31, abs(v107), abs(v109), v31
  v_max3_f32 v30, abs(v110), abs(v112), v30
  v_max3_f32 v31, abs(v111), abs(v113), v31
  v_max3_f32 v30, abs(v114), abs(v116), v30
  v_max3_f32 v31, abs(v115), abs(v117), v31
  v_max3_f32 v30, abs(v118), abs(v120), v30
  v_max3_f32 v31, abs(v119), abs(v121), v31
  v_max3_f32 v30, abs(v122), abs(v124), v30
  v_max3_f32 v31, abs(v123), abs(v125), v31
  v_max3_f32 v30, abs(v126), abs(v128), v30
  v_max3_f32 v31, abs(v127), abs(v129), v31
  v_rcp_f32 v30, v30
  v_rcp_f32 v31, v31
  v_mov_b32 v62, 0x43700000
  v_mul_f32 v30, v62, v30
  v_mul_f32 v31, v62, v31
  v_mul_f32 v162, v30, v162
  v_mul_f32 v163, v30, v163
  v_mul_f32 v164, v30, v164
  v_mul_f32 v165, v30, v165
  v_cvt_pk_fp8_f32 v150, v162, v163 op_sel:[0, 0, 0]
  v_cvt_pk_fp8_f32 v150, v164, v165 op_sel:[0, 0, 1]
  v_mul_f32 v166, v31, v166
  v_mul_f32 v167, v31, v167
  v_mul_f32 v168, v31, v168
  v_mul_f32 v169, v31, v169
  v_cvt_pk_fp8_f32 v151, v166, v167 op_sel:[0, 0, 0]
  v_cvt_pk_fp8_f32 v151, v168, v169 op_sel:[0, 0, 1]
  v_mul_f32 v170, v30, v170
  v_mul_f32 v171, v30, v171
  v_mul_f32 v172, v30, v172
  v_mul_f32 v173, v30, v173
  v_cvt_pk_fp8_f32 v152, v170, v171 op_sel:[0, 0, 0]
  v_cvt_pk_fp8_f32 v152, v172, v173 op_sel:[0, 0, 1]
  v_mul_f32 v174, v31, v174
  v_mul_f32 v175, v31, v175
  v_mul_f32 v176, v31, v176
  v_mul_f32 v177, v31, v177
  v_cvt_pk_fp8_f32 v153, v174, v175 op_sel:[0, 0, 0]
  v_cvt_pk_fp8_f32 v153, v176, v177 op_sel:[0, 0, 1]
  v_rcp_f32 v36, v30
  v_rcp_f32 v37, v31
  v_mov_b32 v32, 0x358637bd
  v_mov_b32 v33, 0x358637bd
  v_max3_f32 v32, abs(v178), abs(v179), v32
  v_max3_f32 v32, abs(v180), abs(v181), v32
  v_max3_f32 v33, abs(v182), abs(v183), v33
  v_max3_f32 v33, abs(v184), abs(v185), v33
  v_lshlrev_b32 v62, 0x3, v0
  s_mul_i32 s60, 0x200, s7
  v_add_u32 v62, s60, v62
  ds_write_b64 v62, v[32:33] offset:18688
  s_waitcnt lgkmcnt(0)
  s_barrier
  v_and_b32 v62, 0xf, v0
  v_lshlrev_b32 v62, 0x3, v62
  ds_read_b64 v[98:99], v62 offset:18688
  ds_read_b64 v[100:101], v62 offset:18816
  ds_read_b64 v[102:103], v62 offset:18944
  ds_read_b64 v[104:105], v62 offset:19072
  ds_read_b64 v[106:107], v62 offset:19200
  ds_read_b64 v[108:109], v62 offset:19328
  ds_read_b64 v[110:111], v62 offset:19456
  ds_read_b64 v[112:113], v62 offset:19584
  ds_read_b64 v[114:115], v62 offset:19712
  ds_read_b64 v[116:117], v62 offset:19840
  ds_read_b64 v[118:119], v62 offset:19968
  ds_read_b64 v[120:121], v62 offset:20096
  ds_read_b64 v[122:123], v62 offset:20224
  ds_read_b64 v[124:125], v62 offset:20352
  ds_read_b64 v[126:127], v62 offset:20480
  ds_read_b64 v[128:129], v62 offset:20608
  s_waitcnt lgkmcnt(0)
  v_max3_f32 v32, abs(v98), abs(v100), v32
  v_max3_f32 v33, abs(v99), abs(v101), v33
  v_max3_f32 v32, abs(v102), abs(v104), v32
  v_max3_f32 v33, abs(v103), abs(v105), v33
  v_max3_f32 v32, abs(v106), abs(v108), v32
  v_max3_f32 v33, abs(v107), abs(v109), v33
  v_max3_f32 v32, abs(v110), abs(v112), v32
  v_max3_f32 v33, abs(v111), abs(v113), v33
  v_max3_f32 v32, abs(v114), abs(v116), v32
  v_max3_f32 v33, abs(v115), abs(v117), v33
  v_max3_f32 v32, abs(v118), abs(v120), v32
  v_max3_f32 v33, abs(v119), abs(v121), v33
  v_max3_f32 v32, abs(v122), abs(v124), v32
  v_max3_f32 v33, abs(v123), abs(v125), v33
  v_max3_f32 v32, abs(v126), abs(v128), v32
  v_max3_f32 v33, abs(v127), abs(v129), v33
  v_rcp_f32 v32, v32
  v_rcp_f32 v33, v33
  v_mov_b32 v62, 0x43700000
  v_mul_f32 v32, v62, v32
  v_mul_f32 v33, v62, v33
  v_mul_f32 v178, v32, v178
  v_mul_f32 v179, v32, v179
  v_mul_f32 v180, v32, v180
  v_mul_f32 v181, v32, v181
  v_cvt_pk_fp8_f32 v154, v178, v179 op_sel:[0, 0, 0]
  v_cvt_pk_fp8_f32 v154, v180, v181 op_sel:[0, 0, 1]
  v_mul_f32 v182, v33, v182
  v_mul_f32 v183, v33, v183
  v_mul_f32 v184, v33, v184
  v_mul_f32 v185, v33, v185
  v_cvt_pk_fp8_f32 v155, v182, v183 op_sel:[0, 0, 0]
  v_cvt_pk_fp8_f32 v155, v184, v185 op_sel:[0, 0, 1]
  v_rcp_f32 v38, v32
  v_rcp_f32 v39, v33
  v_lshrrev_b32 v62, 0x5, v0
  v_lshlrev_b32 v63, 0x5, v62
  v_and_b32 v62, 0x1f, v0
  v_lshrrev_b32 v64, 0x4, v62
  v_add_u32 v63, v64, v63
  v_and_b32 v62, 0xf, v0
  v_lshlrev_b32 v62, 0x1, v62
  v_add_u32 v63, v62, v63
  v_lshlrev_b32 v62, 0x2, v63
  s_mul_i32 s60, 0x100, s7
  v_add_u32_e64 v62, v62, s60
  ds_write_b32 v62, v146 offset:20736
  ds_write_b32 v62, v147 offset:25856
  ds_write_b32 v62, v148 offset:21760
  ds_write_b32 v62, v149 offset:26880
  ds_write_b32 v62, v150 offset:22784
  ds_write_b32 v62, v151 offset:27904
  ds_write_b32 v62, v152 offset:23808
  ds_write_b32 v62, v153 offset:28928
  ds_write_b32 v62, v154 offset:24832
  ds_write_b32 v62, v155 offset:29952
  s_waitcnt lgkmcnt(0)
  s_barrier
  v_lshrrev_b32 v62, 0x4, v0
  v_lshlrev_b32 v63, 0x6, v62
  v_and_b32 v62, 0xf, v0
  v_lshlrev_b32 v62, 0x1, v62
  v_add_u32 v63, v62, v63
  v_lshlrev_b32 v62, 0x2, v63
  ds_read_b64 v[146:147], v62 offset:20736
  ds_read_b64 v[148:149], v62 offset:20864
  ds_read_b64 v[150:151], v62 offset:21760
  ds_read_b64 v[152:153], v62 offset:21888
  ds_read_b64 v[154:155], v62 offset:22784
  ds_read_b64 v[156:157], v62 offset:22912
  ds_read_b64 v[158:159], v62 offset:23808
  ds_read_b64 v[160:161], v62 offset:23936
  ds_read_b64 v[162:163], v62 offset:24832
  ds_read_b64 v[164:165], v62 offset:24960
  ds_read_b64 v[166:167], v62 offset:25856
  ds_read_b64 v[168:169], v62 offset:25984
  ds_read_b64 v[170:171], v62 offset:26880
  ds_read_b64 v[172:173], v62 offset:27008
  ds_read_b64 v[174:175], v62 offset:27904
  ds_read_b64 v[176:177], v62 offset:28032
  ds_read_b64 v[178:179], v62 offset:28928
  ds_read_b64 v[180:181], v62 offset:29056
  ds_read_b64 v[182:183], v62 offset:29952
  ds_read_b64 v[184:185], v62 offset:30080
  s_add_u32 s12, s12, s56
  s_addc_u32 s13, s13, 0x0
  s_add_u32 s16, s16, s79
  s_addc_u32 s17, s17, 0x0
  s_waitcnt lgkmcnt(0)
  s_barrier
  v_mov_b32 v192, 0x0
  v_mov_b32 v224, 0x0
  v_mov_b32 v193, 0x0
  v_mov_b32 v225, 0x0
  v_mov_b32 v194, 0x0
  v_mov_b32 v226, 0x0
  v_mov_b32 v195, 0x0
  v_mov_b32 v227, 0x0
  v_mov_b32 v196, 0x0
  v_mov_b32 v228, 0x0
  v_mov_b32 v197, 0x0
  v_mov_b32 v229, 0x0
  v_mov_b32 v198, 0x0
  v_mov_b32 v230, 0x0
  v_mov_b32 v199, 0x0
  v_mov_b32 v231, 0x0
  v_mov_b32 v200, 0x0
  v_mov_b32 v232, 0x0
  v_mov_b32 v201, 0x0
  v_mov_b32 v233, 0x0
  v_mov_b32 v202, 0x0
  v_mov_b32 v234, 0x0
  v_mov_b32 v203, 0x0
  v_mov_b32 v235, 0x0
  v_mov_b32 v204, 0x0
  v_mov_b32 v236, 0x0
  v_mov_b32 v205, 0x0
  v_mov_b32 v237, 0x0
  v_mov_b32 v206, 0x0
  v_mov_b32 v238, 0x0
  v_mov_b32 v207, 0x0
  v_mov_b32 v239, 0x0
  ds_write_b64 v4, v[192:193] offset:20736
  ds_write_b64 v4, v[194:195] offset:29440
  ds_write_b64 v4, v[196:197] offset:22912
  ds_write_b64 v4, v[198:199] offset:31616
  ds_write_b64 v4, v[200:201] offset:25088
  ds_write_b64 v4, v[202:203] offset:33792
  ds_write_b64 v4, v[204:205] offset:27264
  ds_write_b64 v4, v[206:207] offset:35968
  s_mov_b32 s80, 0x0
  s_waitcnt vmcnt(0) & expcnt(0) & lgkmcnt(0)
  label_gemm2_pi2:
  s_waitcnt vmcnt(32) & lgkmcnt(0)
  s_barrier
  v_mfma_f32_16x16x32_fp8_fp8 v[192:195], acc[0:1], v[146:147], 0x0
  ds_read_b32 v66, v5 offset:20736
  ds_read_b32 v67, v5 offset:25088
  v_mfma_f32_16x16x32_fp8_fp8 v[192:195], acc[2:3], v[148:149], v[192:195]
  buffer_load_dwordx4 acc[80:83], v53, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[196:199], acc[0:1], v[166:167], 0x0
  ds_read_b32 v68, v5 offset:20768
  ds_read_b32 v69, v5 offset:25120
  v_mfma_f32_16x16x32_fp8_fp8 v[196:199], acc[2:3], v[168:169], v[196:199]
  buffer_load_dword v24, v6, s[16:19], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[200:203], acc[4:5], v[146:147], 0x0
  ds_read_b32 v70, v5 offset:20800
  ds_read_b32 v71, v5 offset:25152
  v_mfma_f32_16x16x32_fp8_fp8 v[200:203], acc[6:7], v[148:149], v[200:203]
  buffer_load_dwordx4 acc[84:87], v54, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[204:207], acc[4:5], v[166:167], 0x0
  ds_read_b32 v72, v5 offset:20832
  ds_read_b32 v73, v5 offset:25184
  v_mfma_f32_16x16x32_fp8_fp8 v[204:207], acc[6:7], v[168:169], v[204:207]
  v_mfma_f32_16x16x32_fp8_fp8 v[208:211], acc[8:9], v[146:147], 0x0
  ds_read_b32 v74, v5 offset:29440
  ds_read_b32 v75, v5 offset:33792
  v_mfma_f32_16x16x32_fp8_fp8 v[208:211], acc[10:11], v[148:149], v[208:211]
  buffer_load_dwordx4 acc[88:91], v55, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[212:215], acc[8:9], v[166:167], 0x0
  ds_read_b32 v76, v5 offset:29472
  ds_read_b32 v77, v5 offset:33824
  v_mfma_f32_16x16x32_fp8_fp8 v[212:215], acc[10:11], v[168:169], v[212:215]
  v_mfma_f32_16x16x32_fp8_fp8 v[216:219], acc[12:13], v[146:147], 0x0
  ds_read_b32 v78, v5 offset:29504
  ds_read_b32 v79, v5 offset:33856
  v_mfma_f32_16x16x32_fp8_fp8 v[216:219], acc[14:15], v[148:149], v[216:219]
  buffer_load_dwordx4 acc[92:95], v56, s[12:15], 0x0 offen
  s_add_u32 s12, s12, s78
  s_addc_u32 s13, s13, 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[220:223], acc[12:13], v[166:167], 0x0
  ds_read_b32 v80, v5 offset:29536
  ds_read_b32 v81, v5 offset:33888
  v_mfma_f32_16x16x32_fp8_fp8 v[220:223], acc[14:15], v[168:169], v[220:223]
  v_mul_f32_dpp v62, v23, v34 row_newbcast:0
  v_mov_b32 v63, v62
  v_pk_mul_f32 v[192:193], v[62:63], v[192:193]
  v_pk_mul_f32 v[194:195], v[62:63], v[194:195]
  v_pk_mul_f32 v[200:201], v[62:63], v[200:201]
  v_pk_mul_f32 v[202:203], v[62:63], v[202:203]
  v_mul_f32_dpp v62, v23, v34 row_newbcast:1
  v_mov_b32 v63, v62
  v_pk_mul_f32 v[208:209], v[62:63], v[208:209]
  v_pk_mul_f32 v[210:211], v[62:63], v[210:211]
  v_pk_mul_f32 v[216:217], v[62:63], v[216:217]
  v_pk_mul_f32 v[218:219], v[62:63], v[218:219]
  v_mul_f32_dpp v62, v23, v35 row_newbcast:0
  v_mov_b32 v63, v62
  v_pk_mul_f32 v[196:197], v[62:63], v[196:197]
  v_pk_mul_f32 v[198:199], v[62:63], v[198:199]
  v_pk_mul_f32 v[204:205], v[62:63], v[204:205]
  v_pk_mul_f32 v[206:207], v[62:63], v[206:207]
  v_mul_f32_dpp v62, v23, v35 row_newbcast:1
  v_mov_b32 v63, v62
  v_pk_mul_f32 v[212:213], v[62:63], v[212:213]
  v_pk_mul_f32 v[214:215], v[62:63], v[214:215]
  v_pk_mul_f32 v[220:221], v[62:63], v[220:221]
  v_pk_mul_f32 v[222:223], v[62:63], v[222:223]
  s_waitcnt vmcnt(33)
  v_mfma_f32_16x16x32_fp8_fp8 v[98:101], acc[16:17], v[150:151], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[98:101], acc[18:19], v[152:153], v[98:101]
  buffer_load_dwordx4 acc[96:99], v53, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[102:105], acc[16:17], v[170:171], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[102:105], acc[18:19], v[172:173], v[102:105]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[20:21], v[150:151], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[22:23], v[152:153], v[106:109]
  buffer_load_dwordx4 acc[100:103], v54, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[20:21], v[170:171], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[22:23], v[172:173], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[24:25], v[150:151], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[26:27], v[152:153], v[114:117]
  buffer_load_dwordx4 acc[104:107], v55, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[24:25], v[170:171], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[26:27], v[172:173], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[28:29], v[150:151], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[30:31], v[152:153], v[122:125]
  buffer_load_dwordx4 acc[108:111], v56, s[12:15], 0x0 offen
  s_add_u32 s12, s12, s78
  s_addc_u32 s13, s13, 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[28:29], v[170:171], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[30:31], v[172:173], v[126:129]
  s_waitcnt vmcnt(33)
  v_mfma_f32_16x16x32_fp8_fp8 v[98:101], acc[32:33], v[154:155], v[98:101]
  ds_write_b64 v4, v[224:225] offset:38144
  v_mfma_f32_16x16x32_fp8_fp8 v[98:101], acc[34:35], v[156:157], v[98:101]
  buffer_load_dwordx4 acc[112:115], v53, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[102:105], acc[32:33], v[174:175], v[102:105]
  ds_write_b64 v4, v[226:227] offset:46848
  v_mfma_f32_16x16x32_fp8_fp8 v[102:105], acc[34:35], v[176:177], v[102:105]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[36:37], v[154:155], v[106:109]
  ds_write_b64 v4, v[228:229] offset:40320
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[38:39], v[156:157], v[106:109]
  buffer_load_dwordx4 acc[116:119], v54, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[36:37], v[174:175], v[110:113]
  ds_write_b64 v4, v[230:231] offset:49024
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[38:39], v[176:177], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[40:41], v[154:155], v[114:117]
  ds_write_b64 v4, v[232:233] offset:42496
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[42:43], v[156:157], v[114:117]
  buffer_load_dwordx4 acc[120:123], v55, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[40:41], v[174:175], v[118:121]
  ds_write_b64 v4, v[234:235] offset:51200
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[42:43], v[176:177], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[44:45], v[154:155], v[122:125]
  ds_write_b64 v4, v[236:237] offset:44672
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[46:47], v[156:157], v[122:125]
  buffer_load_dwordx4 acc[124:127], v56, s[12:15], 0x0 offen
  s_add_u32 s12, s12, s78
  s_addc_u32 s13, s13, 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[44:45], v[174:175], v[126:129]
  ds_write_b64 v4, v[238:239] offset:53376
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[46:47], v[176:177], v[126:129]
  v_mul_f32_dpp v62, v23, v36 row_newbcast:2
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[192:193], v[98:99], v[62:63], v[192:193]
  v_pk_fma_f32 v[194:195], v[100:101], v[62:63], v[194:195]
  v_pk_fma_f32 v[200:201], v[106:107], v[62:63], v[200:201]
  v_pk_fma_f32 v[202:203], v[108:109], v[62:63], v[202:203]
  v_mul_f32_dpp v62, v23, v36 row_newbcast:3
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[208:209], v[114:115], v[62:63], v[208:209]
  v_pk_fma_f32 v[210:211], v[116:117], v[62:63], v[210:211]
  v_pk_fma_f32 v[216:217], v[122:123], v[62:63], v[216:217]
  v_pk_fma_f32 v[218:219], v[124:125], v[62:63], v[218:219]
  v_mul_f32_dpp v62, v23, v37 row_newbcast:2
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[196:197], v[102:103], v[62:63], v[196:197]
  v_pk_fma_f32 v[198:199], v[104:105], v[62:63], v[198:199]
  v_pk_fma_f32 v[204:205], v[110:111], v[62:63], v[204:205]
  v_pk_fma_f32 v[206:207], v[112:113], v[62:63], v[206:207]
  v_mul_f32_dpp v62, v23, v37 row_newbcast:3
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[212:213], v[118:119], v[62:63], v[212:213]
  v_pk_fma_f32 v[214:215], v[120:121], v[62:63], v[214:215]
  v_pk_fma_f32 v[220:221], v[126:127], v[62:63], v[220:221]
  v_pk_fma_f32 v[222:223], v[128:129], v[62:63], v[222:223]
  s_waitcnt vmcnt(33)
  v_mfma_f32_16x16x32_fp8_fp8 v[98:101], acc[48:49], v[158:159], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[98:101], acc[50:51], v[160:161], v[98:101]
  buffer_load_dwordx4 acc[128:131], v53, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[102:105], acc[48:49], v[178:179], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[102:105], acc[50:51], v[180:181], v[102:105]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[52:53], v[158:159], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[54:55], v[160:161], v[106:109]
  buffer_load_dwordx4 acc[132:135], v54, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[52:53], v[178:179], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[54:55], v[180:181], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[56:57], v[158:159], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[58:59], v[160:161], v[114:117]
  buffer_load_dwordx4 acc[136:139], v55, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[56:57], v[178:179], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[58:59], v[180:181], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[60:61], v[158:159], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[62:63], v[160:161], v[122:125]
  buffer_load_dwordx4 acc[140:143], v56, s[12:15], 0x0 offen
  s_add_u32 s12, s12, s78
  s_addc_u32 s13, s13, 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[60:61], v[178:179], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[62:63], v[180:181], v[126:129]
  s_waitcnt vmcnt(33)
  v_mfma_f32_16x16x32_fp8_fp8 v[98:101], acc[64:65], v[162:163], v[98:101]
  v_mfma_f32_16x16x32_fp8_fp8 v[98:101], acc[66:67], v[164:165], v[98:101]
  buffer_load_dwordx4 acc[144:147], v53, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[102:105], acc[64:65], v[182:183], v[102:105]
  v_mfma_f32_16x16x32_fp8_fp8 v[102:105], acc[66:67], v[184:185], v[102:105]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[68:69], v[162:163], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[70:71], v[164:165], v[106:109]
  buffer_load_dwordx4 acc[148:151], v54, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[68:69], v[182:183], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[70:71], v[184:185], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[72:73], v[162:163], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[74:75], v[164:165], v[114:117]
  buffer_load_dwordx4 acc[152:155], v55, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[72:73], v[182:183], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[74:75], v[184:185], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[76:77], v[162:163], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[78:79], v[164:165], v[122:125]
  buffer_load_dwordx4 acc[156:159], v56, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[76:77], v[182:183], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[78:79], v[184:185], v[126:129]
  v_mul_f32_dpp v62, v23, v38 row_newbcast:4
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[192:193], v[98:99], v[62:63], v[192:193]
  v_pk_fma_f32 v[194:195], v[100:101], v[62:63], v[194:195]
  v_pk_fma_f32 v[200:201], v[106:107], v[62:63], v[200:201]
  v_pk_fma_f32 v[202:203], v[108:109], v[62:63], v[202:203]
  v_mul_f32_dpp v62, v23, v38 row_newbcast:5
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[208:209], v[114:115], v[62:63], v[208:209]
  v_pk_fma_f32 v[210:211], v[116:117], v[62:63], v[210:211]
  v_pk_fma_f32 v[216:217], v[122:123], v[62:63], v[216:217]
  v_pk_fma_f32 v[218:219], v[124:125], v[62:63], v[218:219]
  v_mul_f32_dpp v62, v23, v39 row_newbcast:4
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[196:197], v[102:103], v[62:63], v[196:197]
  v_pk_fma_f32 v[198:199], v[104:105], v[62:63], v[198:199]
  v_pk_fma_f32 v[204:205], v[110:111], v[62:63], v[204:205]
  v_pk_fma_f32 v[206:207], v[112:113], v[62:63], v[206:207]
  v_mul_f32_dpp v62, v23, v39 row_newbcast:5
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[212:213], v[118:119], v[62:63], v[212:213]
  v_pk_fma_f32 v[214:215], v[120:121], v[62:63], v[214:215]
  v_pk_fma_f32 v[220:221], v[126:127], v[62:63], v[220:221]
  v_pk_fma_f32 v[222:223], v[128:129], v[62:63], v[222:223]
  s_add_u32 s60, 0x200, s80
  s_cmp_lt_u32 s60, s81
  s_cselect_b32 s56, s56, 0x0
  s_cselect_b32 s78, s78, 0x0
  s_cselect_b32 s79, s79, 0x0
  s_add_u32 s12, s12, s56
  s_addc_u32 s13, s13, 0x0
  s_add_u32 s16, s16, s79
  s_addc_u32 s17, s17, 0x0
  v_mov_b32 v62, v25
  v_mov_b32 v63, v25
  v_pk_mul_f32 v[192:193], v[62:63], v[192:193]
  v_pk_mul_f32 v[194:195], v[62:63], v[194:195]
  v_pk_mul_f32 v[200:201], v[62:63], v[200:201]
  v_pk_mul_f32 v[202:203], v[62:63], v[202:203]
  v_pk_mul_f32 v[208:209], v[62:63], v[208:209]
  v_pk_mul_f32 v[210:211], v[62:63], v[210:211]
  v_pk_mul_f32 v[216:217], v[62:63], v[216:217]
  v_pk_mul_f32 v[218:219], v[62:63], v[218:219]
  v_mov_b32 v62, v26
  v_mov_b32 v63, v26
  v_pk_mul_f32 v[196:197], v[62:63], v[196:197]
  v_pk_mul_f32 v[198:199], v[62:63], v[198:199]
  v_pk_mul_f32 v[204:205], v[62:63], v[204:205]
  v_pk_mul_f32 v[206:207], v[62:63], v[206:207]
  v_pk_mul_f32 v[212:213], v[62:63], v[212:213]
  v_pk_mul_f32 v[214:215], v[62:63], v[214:215]
  v_pk_mul_f32 v[220:221], v[62:63], v[220:221]
  v_pk_mul_f32 v[222:223], v[62:63], v[222:223]
  v_cmp_u_f32_e64 s[48:49], v192, v192
  v_add3_u32 v57, v192, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v193, v193
  v_add3_u32 v57, v193, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v192, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v194, v194
  v_add3_u32 v57, v194, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v195, v195
  v_add3_u32 v57, v195, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v193, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v196, v196
  v_add3_u32 v57, v196, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v197, v197
  v_add3_u32 v57, v197, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v194, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v198, v198
  v_add3_u32 v57, v198, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v199, v199
  v_add3_u32 v57, v199, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v195, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v200, v200
  v_add3_u32 v57, v200, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v201, v201
  v_add3_u32 v57, v201, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v196, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v202, v202
  v_add3_u32 v57, v202, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v203, v203
  v_add3_u32 v57, v203, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v197, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v204, v204
  v_add3_u32 v57, v204, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v205, v205
  v_add3_u32 v57, v205, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v198, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v206, v206
  v_add3_u32 v57, v206, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v207, v207
  v_add3_u32 v57, v207, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v199, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v208, v208
  v_add3_u32 v57, v208, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v209, v209
  v_add3_u32 v57, v209, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v200, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v210, v210
  v_add3_u32 v57, v210, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v211, v211
  v_add3_u32 v57, v211, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v201, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v212, v212
  v_add3_u32 v57, v212, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v213, v213
  v_add3_u32 v57, v213, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v202, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v214, v214
  v_add3_u32 v57, v214, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v215, v215
  v_add3_u32 v57, v215, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v203, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v216, v216
  v_add3_u32 v57, v216, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v217, v217
  v_add3_u32 v57, v217, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v204, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v218, v218
  v_add3_u32 v57, v218, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v219, v219
  v_add3_u32 v57, v219, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v205, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v220, v220
  v_add3_u32 v57, v220, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v221, v221
  v_add3_u32 v57, v221, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v206, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v222, v222
  v_add3_u32 v57, v222, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v223, v223
  v_add3_u32 v57, v223, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v207, v63, v62, s52
  s_cmp_ge_u32 s80, 0x200
  s_cselect_b32 s59, 0x200, s59
  s_mov_b64 exec, s[20:21]
  global_atomic_pk_add_bf16 v82, v66, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[20:21]
  global_atomic_pk_add_bf16 v82, v67, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[22:23]
  global_atomic_pk_add_bf16 v84, v68, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[22:23]
  global_atomic_pk_add_bf16 v84, v69, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[24:25]
  global_atomic_pk_add_bf16 v86, v70, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[24:25]
  global_atomic_pk_add_bf16 v86, v71, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[26:27]
  global_atomic_pk_add_bf16 v88, v72, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[26:27]
  global_atomic_pk_add_bf16 v88, v73, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[28:29]
  global_atomic_pk_add_bf16 v90, v74, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[28:29]
  global_atomic_pk_add_bf16 v90, v75, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[30:31]
  global_atomic_pk_add_bf16 v92, v76, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[30:31]
  global_atomic_pk_add_bf16 v92, v77, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[32:33]
  global_atomic_pk_add_bf16 v94, v78, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[32:33]
  global_atomic_pk_add_bf16 v94, v79, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[34:35]
  global_atomic_pk_add_bf16 v96, v80, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[34:35]
  global_atomic_pk_add_bf16 v96, v81, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_add_u32 s8, s8, s59
  s_addc_u32 s9, s9, 0x0
  s_addk_i32 s80, 256
  s_cmp_lt_i32 s80, s81
  s_cbranch_scc0 label_aligned_exit
  s_waitcnt vmcnt(32) & lgkmcnt(0)
  s_barrier
  v_mfma_f32_16x16x32_fp8_fp8 v[224:227], acc[80:81], v[146:147], 0x0
  ds_read_b32 v66, v5 offset:38144
  ds_read_b32 v67, v5 offset:42496
  v_mfma_f32_16x16x32_fp8_fp8 v[224:227], acc[82:83], v[148:149], v[224:227]
  buffer_load_dwordx4 acc[0:3], v53, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[228:231], acc[80:81], v[166:167], 0x0
  ds_read_b32 v68, v5 offset:38176
  ds_read_b32 v69, v5 offset:42528
  v_mfma_f32_16x16x32_fp8_fp8 v[228:231], acc[82:83], v[168:169], v[228:231]
  buffer_load_dword v23, v6, s[16:19], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[232:235], acc[84:85], v[146:147], 0x0
  ds_read_b32 v70, v5 offset:38208
  ds_read_b32 v71, v5 offset:42560
  v_mfma_f32_16x16x32_fp8_fp8 v[232:235], acc[86:87], v[148:149], v[232:235]
  buffer_load_dwordx4 acc[4:7], v54, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[236:239], acc[84:85], v[166:167], 0x0
  ds_read_b32 v72, v5 offset:38240
  ds_read_b32 v73, v5 offset:42592
  v_mfma_f32_16x16x32_fp8_fp8 v[236:239], acc[86:87], v[168:169], v[236:239]
  v_mfma_f32_16x16x32_fp8_fp8 v[240:243], acc[88:89], v[146:147], 0x0
  ds_read_b32 v74, v5 offset:46848
  ds_read_b32 v75, v5 offset:51200
  v_mfma_f32_16x16x32_fp8_fp8 v[240:243], acc[90:91], v[148:149], v[240:243]
  buffer_load_dwordx4 acc[8:11], v55, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[244:247], acc[88:89], v[166:167], 0x0
  ds_read_b32 v76, v5 offset:46880
  ds_read_b32 v77, v5 offset:51232
  v_mfma_f32_16x16x32_fp8_fp8 v[244:247], acc[90:91], v[168:169], v[244:247]
  v_mfma_f32_16x16x32_fp8_fp8 v[248:251], acc[92:93], v[146:147], 0x0
  ds_read_b32 v78, v5 offset:46912
  ds_read_b32 v79, v5 offset:51264
  v_mfma_f32_16x16x32_fp8_fp8 v[248:251], acc[94:95], v[148:149], v[248:251]
  buffer_load_dwordx4 acc[12:15], v56, s[12:15], 0x0 offen
  s_add_u32 s12, s12, s78
  s_addc_u32 s13, s13, 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[252:255], acc[92:93], v[166:167], 0x0
  ds_read_b32 v80, v5 offset:46944
  ds_read_b32 v81, v5 offset:51296
  v_mfma_f32_16x16x32_fp8_fp8 v[252:255], acc[94:95], v[168:169], v[252:255]
  v_mul_f32_dpp v62, v24, v34 row_newbcast:0
  v_mov_b32 v63, v62
  v_pk_mul_f32 v[224:225], v[62:63], v[224:225]
  v_pk_mul_f32 v[226:227], v[62:63], v[226:227]
  v_pk_mul_f32 v[232:233], v[62:63], v[232:233]
  v_pk_mul_f32 v[234:235], v[62:63], v[234:235]
  v_mul_f32_dpp v62, v24, v34 row_newbcast:1
  v_mov_b32 v63, v62
  v_pk_mul_f32 v[240:241], v[62:63], v[240:241]
  v_pk_mul_f32 v[242:243], v[62:63], v[242:243]
  v_pk_mul_f32 v[248:249], v[62:63], v[248:249]
  v_pk_mul_f32 v[250:251], v[62:63], v[250:251]
  v_mul_f32_dpp v62, v24, v35 row_newbcast:0
  v_mov_b32 v63, v62
  v_pk_mul_f32 v[228:229], v[62:63], v[228:229]
  v_pk_mul_f32 v[230:231], v[62:63], v[230:231]
  v_pk_mul_f32 v[236:237], v[62:63], v[236:237]
  v_pk_mul_f32 v[238:239], v[62:63], v[238:239]
  v_mul_f32_dpp v62, v24, v35 row_newbcast:1
  v_mov_b32 v63, v62
  v_pk_mul_f32 v[244:245], v[62:63], v[244:245]
  v_pk_mul_f32 v[246:247], v[62:63], v[246:247]
  v_pk_mul_f32 v[252:253], v[62:63], v[252:253]
  v_pk_mul_f32 v[254:255], v[62:63], v[254:255]
  s_waitcnt vmcnt(33)
  v_mfma_f32_16x16x32_fp8_fp8 v[98:101], acc[96:97], v[150:151], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[98:101], acc[98:99], v[152:153], v[98:101]
  buffer_load_dwordx4 acc[16:19], v53, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[102:105], acc[96:97], v[170:171], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[102:105], acc[98:99], v[172:173], v[102:105]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[100:101], v[150:151], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[102:103], v[152:153], v[106:109]
  buffer_load_dwordx4 acc[20:23], v54, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[100:101], v[170:171], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[102:103], v[172:173], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[104:105], v[150:151], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[106:107], v[152:153], v[114:117]
  buffer_load_dwordx4 acc[24:27], v55, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[104:105], v[170:171], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[106:107], v[172:173], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[108:109], v[150:151], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[110:111], v[152:153], v[122:125]
  buffer_load_dwordx4 acc[28:31], v56, s[12:15], 0x0 offen
  s_add_u32 s12, s12, s78
  s_addc_u32 s13, s13, 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[108:109], v[170:171], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[110:111], v[172:173], v[126:129]
  s_waitcnt vmcnt(33)
  v_mfma_f32_16x16x32_fp8_fp8 v[98:101], acc[112:113], v[154:155], v[98:101]
  ds_write_b64 v4, v[192:193] offset:20736
  v_mfma_f32_16x16x32_fp8_fp8 v[98:101], acc[114:115], v[156:157], v[98:101]
  buffer_load_dwordx4 acc[32:35], v53, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[102:105], acc[112:113], v[174:175], v[102:105]
  ds_write_b64 v4, v[194:195] offset:29440
  v_mfma_f32_16x16x32_fp8_fp8 v[102:105], acc[114:115], v[176:177], v[102:105]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[116:117], v[154:155], v[106:109]
  ds_write_b64 v4, v[196:197] offset:22912
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[118:119], v[156:157], v[106:109]
  buffer_load_dwordx4 acc[36:39], v54, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[116:117], v[174:175], v[110:113]
  ds_write_b64 v4, v[198:199] offset:31616
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[118:119], v[176:177], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[120:121], v[154:155], v[114:117]
  ds_write_b64 v4, v[200:201] offset:25088
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[122:123], v[156:157], v[114:117]
  buffer_load_dwordx4 acc[40:43], v55, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[120:121], v[174:175], v[118:121]
  ds_write_b64 v4, v[202:203] offset:33792
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[122:123], v[176:177], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[124:125], v[154:155], v[122:125]
  ds_write_b64 v4, v[204:205] offset:27264
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[126:127], v[156:157], v[122:125]
  buffer_load_dwordx4 acc[44:47], v56, s[12:15], 0x0 offen
  s_add_u32 s12, s12, s78
  s_addc_u32 s13, s13, 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[124:125], v[174:175], v[126:129]
  ds_write_b64 v4, v[206:207] offset:35968
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[126:127], v[176:177], v[126:129]
  v_mul_f32_dpp v62, v24, v36 row_newbcast:2
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[224:225], v[98:99], v[62:63], v[224:225]
  v_pk_fma_f32 v[226:227], v[100:101], v[62:63], v[226:227]
  v_pk_fma_f32 v[232:233], v[106:107], v[62:63], v[232:233]
  v_pk_fma_f32 v[234:235], v[108:109], v[62:63], v[234:235]
  v_mul_f32_dpp v62, v24, v36 row_newbcast:3
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[240:241], v[114:115], v[62:63], v[240:241]
  v_pk_fma_f32 v[242:243], v[116:117], v[62:63], v[242:243]
  v_pk_fma_f32 v[248:249], v[122:123], v[62:63], v[248:249]
  v_pk_fma_f32 v[250:251], v[124:125], v[62:63], v[250:251]
  v_mul_f32_dpp v62, v24, v37 row_newbcast:2
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[228:229], v[102:103], v[62:63], v[228:229]
  v_pk_fma_f32 v[230:231], v[104:105], v[62:63], v[230:231]
  v_pk_fma_f32 v[236:237], v[110:111], v[62:63], v[236:237]
  v_pk_fma_f32 v[238:239], v[112:113], v[62:63], v[238:239]
  v_mul_f32_dpp v62, v24, v37 row_newbcast:3
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[244:245], v[118:119], v[62:63], v[244:245]
  v_pk_fma_f32 v[246:247], v[120:121], v[62:63], v[246:247]
  v_pk_fma_f32 v[252:253], v[126:127], v[62:63], v[252:253]
  v_pk_fma_f32 v[254:255], v[128:129], v[62:63], v[254:255]
  s_waitcnt vmcnt(33)
  v_mfma_f32_16x16x32_fp8_fp8 v[98:101], acc[128:129], v[158:159], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[98:101], acc[130:131], v[160:161], v[98:101]
  buffer_load_dwordx4 acc[48:51], v53, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[102:105], acc[128:129], v[178:179], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[102:105], acc[130:131], v[180:181], v[102:105]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[132:133], v[158:159], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[134:135], v[160:161], v[106:109]
  buffer_load_dwordx4 acc[52:55], v54, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[132:133], v[178:179], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[134:135], v[180:181], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[136:137], v[158:159], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[138:139], v[160:161], v[114:117]
  buffer_load_dwordx4 acc[56:59], v55, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[136:137], v[178:179], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[138:139], v[180:181], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[140:141], v[158:159], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[142:143], v[160:161], v[122:125]
  buffer_load_dwordx4 acc[60:63], v56, s[12:15], 0x0 offen
  s_add_u32 s12, s12, s78
  s_addc_u32 s13, s13, 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[140:141], v[178:179], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[142:143], v[180:181], v[126:129]
  s_waitcnt vmcnt(33)
  v_mfma_f32_16x16x32_fp8_fp8 v[98:101], acc[144:145], v[162:163], v[98:101]
  v_mfma_f32_16x16x32_fp8_fp8 v[98:101], acc[146:147], v[164:165], v[98:101]
  buffer_load_dwordx4 acc[64:67], v53, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[102:105], acc[144:145], v[182:183], v[102:105]
  v_mfma_f32_16x16x32_fp8_fp8 v[102:105], acc[146:147], v[184:185], v[102:105]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[148:149], v[162:163], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[150:151], v[164:165], v[106:109]
  buffer_load_dwordx4 acc[68:71], v54, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[148:149], v[182:183], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[150:151], v[184:185], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[152:153], v[162:163], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[154:155], v[164:165], v[114:117]
  buffer_load_dwordx4 acc[72:75], v55, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[152:153], v[182:183], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[154:155], v[184:185], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[156:157], v[162:163], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[158:159], v[164:165], v[122:125]
  buffer_load_dwordx4 acc[76:79], v56, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[156:157], v[182:183], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[158:159], v[184:185], v[126:129]
  v_mul_f32_dpp v62, v24, v38 row_newbcast:4
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[224:225], v[98:99], v[62:63], v[224:225]
  v_pk_fma_f32 v[226:227], v[100:101], v[62:63], v[226:227]
  v_pk_fma_f32 v[232:233], v[106:107], v[62:63], v[232:233]
  v_pk_fma_f32 v[234:235], v[108:109], v[62:63], v[234:235]
  v_mul_f32_dpp v62, v24, v38 row_newbcast:5
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[240:241], v[114:115], v[62:63], v[240:241]
  v_pk_fma_f32 v[242:243], v[116:117], v[62:63], v[242:243]
  v_pk_fma_f32 v[248:249], v[122:123], v[62:63], v[248:249]
  v_pk_fma_f32 v[250:251], v[124:125], v[62:63], v[250:251]
  v_mul_f32_dpp v62, v24, v39 row_newbcast:4
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[228:229], v[102:103], v[62:63], v[228:229]
  v_pk_fma_f32 v[230:231], v[104:105], v[62:63], v[230:231]
  v_pk_fma_f32 v[236:237], v[110:111], v[62:63], v[236:237]
  v_pk_fma_f32 v[238:239], v[112:113], v[62:63], v[238:239]
  v_mul_f32_dpp v62, v24, v39 row_newbcast:5
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[244:245], v[118:119], v[62:63], v[244:245]
  v_pk_fma_f32 v[246:247], v[120:121], v[62:63], v[246:247]
  v_pk_fma_f32 v[252:253], v[126:127], v[62:63], v[252:253]
  v_pk_fma_f32 v[254:255], v[128:129], v[62:63], v[254:255]
  s_add_u32 s60, 0x200, s80
  s_cmp_lt_u32 s60, s81
  s_cselect_b32 s56, s56, 0x0
  s_cselect_b32 s78, s78, 0x0
  s_cselect_b32 s79, s79, 0x0
  s_add_u32 s12, s12, s56
  s_addc_u32 s13, s13, 0x0
  s_add_u32 s16, s16, s79
  s_addc_u32 s17, s17, 0x0
  v_mov_b32 v62, v25
  v_mov_b32 v63, v25
  v_pk_mul_f32 v[224:225], v[62:63], v[224:225]
  v_pk_mul_f32 v[226:227], v[62:63], v[226:227]
  v_pk_mul_f32 v[232:233], v[62:63], v[232:233]
  v_pk_mul_f32 v[234:235], v[62:63], v[234:235]
  v_pk_mul_f32 v[240:241], v[62:63], v[240:241]
  v_pk_mul_f32 v[242:243], v[62:63], v[242:243]
  v_pk_mul_f32 v[248:249], v[62:63], v[248:249]
  v_pk_mul_f32 v[250:251], v[62:63], v[250:251]
  v_mov_b32 v62, v26
  v_mov_b32 v63, v26
  v_pk_mul_f32 v[228:229], v[62:63], v[228:229]
  v_pk_mul_f32 v[230:231], v[62:63], v[230:231]
  v_pk_mul_f32 v[236:237], v[62:63], v[236:237]
  v_pk_mul_f32 v[238:239], v[62:63], v[238:239]
  v_pk_mul_f32 v[244:245], v[62:63], v[244:245]
  v_pk_mul_f32 v[246:247], v[62:63], v[246:247]
  v_pk_mul_f32 v[252:253], v[62:63], v[252:253]
  v_pk_mul_f32 v[254:255], v[62:63], v[254:255]
  v_cmp_u_f32_e64 s[48:49], v224, v224
  v_add3_u32 v57, v224, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v225, v225
  v_add3_u32 v57, v225, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v224, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v226, v226
  v_add3_u32 v57, v226, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v227, v227
  v_add3_u32 v57, v227, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v225, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v228, v228
  v_add3_u32 v57, v228, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v229, v229
  v_add3_u32 v57, v229, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v226, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v230, v230
  v_add3_u32 v57, v230, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v231, v231
  v_add3_u32 v57, v231, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v227, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v232, v232
  v_add3_u32 v57, v232, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v233, v233
  v_add3_u32 v57, v233, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v228, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v234, v234
  v_add3_u32 v57, v234, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v235, v235
  v_add3_u32 v57, v235, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v229, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v236, v236
  v_add3_u32 v57, v236, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v237, v237
  v_add3_u32 v57, v237, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v230, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v238, v238
  v_add3_u32 v57, v238, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v239, v239
  v_add3_u32 v57, v239, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v231, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v240, v240
  v_add3_u32 v57, v240, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v241, v241
  v_add3_u32 v57, v241, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v232, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v242, v242
  v_add3_u32 v57, v242, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v243, v243
  v_add3_u32 v57, v243, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v233, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v244, v244
  v_add3_u32 v57, v244, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v245, v245
  v_add3_u32 v57, v245, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v234, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v246, v246
  v_add3_u32 v57, v246, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v247, v247
  v_add3_u32 v57, v247, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v235, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v248, v248
  v_add3_u32 v57, v248, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v249, v249
  v_add3_u32 v57, v249, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v236, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v250, v250
  v_add3_u32 v57, v250, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v251, v251
  v_add3_u32 v57, v251, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v237, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v252, v252
  v_add3_u32 v57, v252, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v253, v253
  v_add3_u32 v57, v253, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v238, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v254, v254
  v_add3_u32 v57, v254, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v255, v255
  v_add3_u32 v57, v255, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v239, v63, v62, s52
  s_cmp_ge_u32 s80, 0x200
  s_cselect_b32 s59, 0x200, s59
  s_mov_b64 exec, s[20:21]
  global_atomic_pk_add_bf16 v82, v66, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[20:21]
  global_atomic_pk_add_bf16 v82, v67, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[22:23]
  global_atomic_pk_add_bf16 v84, v68, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[22:23]
  global_atomic_pk_add_bf16 v84, v69, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[24:25]
  global_atomic_pk_add_bf16 v86, v70, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[24:25]
  global_atomic_pk_add_bf16 v86, v71, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[26:27]
  global_atomic_pk_add_bf16 v88, v72, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[26:27]
  global_atomic_pk_add_bf16 v88, v73, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[28:29]
  global_atomic_pk_add_bf16 v90, v74, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[28:29]
  global_atomic_pk_add_bf16 v90, v75, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[30:31]
  global_atomic_pk_add_bf16 v92, v76, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[30:31]
  global_atomic_pk_add_bf16 v92, v77, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[32:33]
  global_atomic_pk_add_bf16 v94, v78, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[32:33]
  global_atomic_pk_add_bf16 v94, v79, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[34:35]
  global_atomic_pk_add_bf16 v96, v80, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[34:35]
  global_atomic_pk_add_bf16 v96, v81, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_add_u32 s8, s8, s59
  s_addc_u32 s9, s9, 0x0
  s_addk_i32 s80, 256
  s_cmp_lt_i32 s80, s81
  s_cbranch_scc0 label_aligned_exit
  s_branch label_gemm2_pi2
  label_gemm0_pi3:
  s_waitcnt vmcnt(12) & lgkmcnt(0)
  s_barrier
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[0:1], v[192:193], 0x0
  buffer_load_dwordx4 acc[80:83], v48, s[92:95], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[2:3], v[194:195], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[4:5], v[196:197], v[106:109]
  buffer_load_dword v40, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x100, s51
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[6:7], v[198:199], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[0:1], v[208:209], 0x0
  buffer_load_dwordx4 acc[84:87], v48, s[92:95], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[2:3], v[210:211], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[4:5], v[212:213], v[110:113]
  buffer_load_dword v41, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x200, s51
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[6:7], v[214:215], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[16:17], v[192:193], 0x0
  buffer_load_dwordx4 acc[96:99], v49, s[92:95], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[18:19], v[194:195], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[20:21], v[196:197], v[114:117]
  buffer_load_dword v42, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x300, s51
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[22:23], v[198:199], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[16:17], v[208:209], 0x0
  buffer_load_dwordx4 acc[100:103], v49, s[92:95], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[18:19], v[210:211], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[20:21], v[212:213], v[118:121]
  buffer_load_dword v43, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x400, s51
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[22:23], v[214:215], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[32:33], v[192:193], 0x0
  buffer_load_dwordx4 acc[112:115], v50, s[92:95], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[34:35], v[194:195], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[36:37], v[196:197], v[122:125]
  buffer_load_dword v44, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x500, s51
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[38:39], v[198:199], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[32:33], v[208:209], 0x0
  buffer_load_dwordx4 acc[116:119], v50, s[92:95], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[34:35], v[210:211], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[36:37], v[212:213], v[126:129]
  buffer_load_dword v45, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x600, s51
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[38:39], v[214:215], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[48:49], v[192:193], 0x0
  buffer_load_dwordx4 acc[128:131], v51, s[92:95], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[50:51], v[194:195], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[52:53], v[196:197], v[130:133]
  buffer_load_dword v46, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x700, s51
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[54:55], v[198:199], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[48:49], v[208:209], 0x0
  buffer_load_dwordx4 acc[132:135], v51, s[92:95], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[50:51], v[210:211], v[134:137]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[52:53], v[212:213], v[134:137]
  buffer_load_dword v47, s[20:23], 0x0 offen lds
  s_add_u32 m0, s51, s76
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[54:55], v[214:215], v[134:137]
  s_waitcnt vmcnt(26)
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[64:65], v[192:193], 0x0
  buffer_load_dwordx4 acc[144:147], v52, s[92:95], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[66:67], v[194:195], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[68:69], v[196:197], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[70:71], v[198:199], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[64:65], v[208:209], 0x0
  buffer_load_dwordx4 acc[148:151], v52, s[92:95], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[66:67], v[210:211], v[142:145]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[68:69], v[212:213], v[142:145]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[70:71], v[214:215], v[142:145]
  buffer_load_dword v7, s[28:31], 0x0 offen lds
  s_add_u32 m0, 0x0, s50
  buffer_load_dword v24, v13, s[32:35], 0x0 offen
  v_mul_f32_dpp v62, v23, v15 row_newbcast:0
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[146:147], v[106:107], v[62:63], v[146:147]
  v_pk_fma_f32 v[148:149], v[108:109], v[62:63], v[148:149]
  v_mul_f32_dpp v62, v23, v15 row_newbcast:1
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[154:155], v[114:115], v[62:63], v[154:155]
  v_pk_fma_f32 v[156:157], v[116:117], v[62:63], v[156:157]
  v_pk_fma_f32 v[162:163], v[122:123], v[62:63], v[162:163]
  v_pk_fma_f32 v[164:165], v[124:125], v[62:63], v[164:165]
  v_mul_f32_dpp v62, v23, v15 row_newbcast:2
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[170:171], v[130:131], v[62:63], v[170:171]
  v_pk_fma_f32 v[172:173], v[132:133], v[62:63], v[172:173]
  v_pk_fma_f32 v[178:179], v[138:139], v[62:63], v[178:179]
  v_pk_fma_f32 v[180:181], v[140:141], v[62:63], v[180:181]
  v_mul_f32_dpp v62, v23, v16 row_newbcast:0
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[150:151], v[110:111], v[62:63], v[150:151]
  v_pk_fma_f32 v[152:153], v[112:113], v[62:63], v[152:153]
  v_mul_f32_dpp v62, v23, v16 row_newbcast:1
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[158:159], v[118:119], v[62:63], v[158:159]
  v_pk_fma_f32 v[160:161], v[120:121], v[62:63], v[160:161]
  v_pk_fma_f32 v[166:167], v[126:127], v[62:63], v[166:167]
  v_pk_fma_f32 v[168:169], v[128:129], v[62:63], v[168:169]
  v_mul_f32_dpp v62, v23, v16 row_newbcast:2
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[174:175], v[134:135], v[62:63], v[174:175]
  v_pk_fma_f32 v[176:177], v[136:137], v[62:63], v[176:177]
  v_pk_fma_f32 v[182:183], v[142:143], v[62:63], v[182:183]
  v_pk_fma_f32 v[184:185], v[144:145], v[62:63], v[184:185]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[8:9], v[200:201], 0x0
  buffer_load_dwordx4 acc[88:91], v48, s[92:95], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[10:11], v[202:203], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[12:13], v[204:205], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[14:15], v[206:207], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[8:9], v[216:217], 0x0
  buffer_load_dwordx4 acc[92:95], v48, s[92:95], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[10:11], v[218:219], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[12:13], v[220:221], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[14:15], v[222:223], v[110:113]
  s_waitcnt vmcnt(26)
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[24:25], v[200:201], 0x0
  buffer_load_dwordx4 acc[104:107], v49, s[92:95], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[26:27], v[202:203], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[28:29], v[204:205], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[30:31], v[206:207], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[24:25], v[216:217], 0x0
  buffer_load_dwordx4 acc[108:111], v49, s[92:95], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[26:27], v[218:219], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[28:29], v[220:221], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[30:31], v[222:223], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[40:41], v[200:201], 0x0
  buffer_load_dwordx4 acc[120:123], v50, s[92:95], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[42:43], v[202:203], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[44:45], v[204:205], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[46:47], v[206:207], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[40:41], v[216:217], 0x0
  buffer_load_dwordx4 acc[124:127], v50, s[92:95], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[42:43], v[218:219], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[44:45], v[220:221], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[46:47], v[222:223], v[126:129]
  s_waitcnt vmcnt(26)
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[56:57], v[200:201], 0x0
  buffer_load_dwordx4 acc[136:139], v51, s[92:95], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[58:59], v[202:203], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[60:61], v[204:205], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[62:63], v[206:207], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[56:57], v[216:217], 0x0
  buffer_load_dwordx4 acc[140:143], v51, s[92:95], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[58:59], v[218:219], v[134:137]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[60:61], v[220:221], v[134:137]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[62:63], v[222:223], v[134:137]
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[72:73], v[200:201], 0x0
  buffer_load_dwordx4 acc[152:155], v52, s[92:95], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[74:75], v[202:203], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[76:77], v[204:205], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[78:79], v[206:207], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[72:73], v[216:217], 0x0
  buffer_load_dwordx4 acc[156:159], v52, s[92:95], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[74:75], v[218:219], v[142:145]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[76:77], v[220:221], v[142:145]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[78:79], v[222:223], v[142:145]
  v_mul_f32_dpp v62, v23, v17 row_newbcast:4
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[146:147], v[106:107], v[62:63], v[146:147]
  v_pk_fma_f32 v[148:149], v[108:109], v[62:63], v[148:149]
  v_mul_f32_dpp v62, v23, v17 row_newbcast:5
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[154:155], v[114:115], v[62:63], v[154:155]
  v_pk_fma_f32 v[156:157], v[116:117], v[62:63], v[156:157]
  v_pk_fma_f32 v[162:163], v[122:123], v[62:63], v[162:163]
  v_pk_fma_f32 v[164:165], v[124:125], v[62:63], v[164:165]
  v_mul_f32_dpp v62, v23, v17 row_newbcast:6
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[170:171], v[130:131], v[62:63], v[170:171]
  v_pk_fma_f32 v[172:173], v[132:133], v[62:63], v[172:173]
  v_pk_fma_f32 v[178:179], v[138:139], v[62:63], v[178:179]
  v_pk_fma_f32 v[180:181], v[140:141], v[62:63], v[180:181]
  v_mul_f32_dpp v62, v23, v18 row_newbcast:4
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[150:151], v[110:111], v[62:63], v[150:151]
  v_pk_fma_f32 v[152:153], v[112:113], v[62:63], v[152:153]
  v_mul_f32_dpp v62, v23, v18 row_newbcast:5
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[158:159], v[118:119], v[62:63], v[158:159]
  v_pk_fma_f32 v[160:161], v[120:121], v[62:63], v[160:161]
  v_pk_fma_f32 v[166:167], v[126:127], v[62:63], v[166:167]
  v_pk_fma_f32 v[168:169], v[128:129], v[62:63], v[168:169]
  v_mul_f32_dpp v62, v23, v18 row_newbcast:6
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[174:175], v[134:135], v[62:63], v[174:175]
  v_pk_fma_f32 v[176:177], v[136:137], v[62:63], v[176:177]
  v_pk_fma_f32 v[182:183], v[142:143], v[62:63], v[182:183]
  v_pk_fma_f32 v[184:185], v[144:145], v[62:63], v[184:185]
  s_add_u32 s60, 0x100, s80
  s_cmp_lt_u32 s60, s81
  s_cselect_b32 s4, s4, 0x0
  s_add_u32 s32, s32, s4
  s_addc_u32 s33, s33, 0x0
  s_waitcnt vmcnt(12)
  s_barrier
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[80:81], v[192:193], 0x0
  buffer_load_dwordx4 acc[0:3], v48, s[24:27], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[82:83], v[194:195], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[84:85], v[196:197], v[106:109]
  buffer_load_dword v23, v11, s[32:35], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[86:87], v[198:199], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[80:81], v[208:209], 0x0
  buffer_load_dwordx4 acc[4:7], v48, s[24:27], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[82:83], v[210:211], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[84:85], v[212:213], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[86:87], v[214:215], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[96:97], v[192:193], 0x0
  buffer_load_dwordx4 acc[16:19], v49, s[24:27], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[98:99], v[194:195], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[100:101], v[196:197], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[102:103], v[198:199], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[96:97], v[208:209], 0x0
  buffer_load_dwordx4 acc[20:23], v49, s[24:27], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[98:99], v[210:211], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[100:101], v[212:213], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[102:103], v[214:215], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[112:113], v[192:193], 0x0
  buffer_load_dwordx4 acc[32:35], v50, s[24:27], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[114:115], v[194:195], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[116:117], v[196:197], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[118:119], v[198:199], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[112:113], v[208:209], 0x0
  buffer_load_dwordx4 acc[36:39], v50, s[24:27], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[114:115], v[210:211], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[116:117], v[212:213], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[118:119], v[214:215], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[128:129], v[192:193], 0x0
  buffer_load_dwordx4 acc[48:51], v51, s[24:27], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[130:131], v[194:195], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[132:133], v[196:197], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[134:135], v[198:199], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[128:129], v[208:209], 0x0
  buffer_load_dwordx4 acc[52:55], v51, s[24:27], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[130:131], v[210:211], v[134:137]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[132:133], v[212:213], v[134:137]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[134:135], v[214:215], v[134:137]
  s_waitcnt vmcnt(17)
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[144:145], v[192:193], 0x0
  buffer_load_dwordx4 acc[64:67], v52, s[24:27], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[146:147], v[194:195], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[148:149], v[196:197], v[138:141]
  ds_read_b128 v[224:227], v2 offset:9344
  ds_read_b32 v19, v3 offset:17664
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[150:151], v[198:199], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[144:145], v[208:209], 0x0
  buffer_load_dwordx4 acc[68:71], v52, s[24:27], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[146:147], v[210:211], v[142:145]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[148:149], v[212:213], v[142:145]
  ds_read_b128 v[228:231], v2 offset:9408
  ds_read_b32 v20, v3 offset:17920
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[150:151], v[214:215], v[142:145]
  v_mul_f32_dpp v62, v24, v15 row_newbcast:0
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[66:67], v[106:107], v[62:63], v[66:67]
  v_pk_fma_f32 v[68:69], v[108:109], v[62:63], v[68:69]
  v_mul_f32_dpp v62, v24, v15 row_newbcast:1
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[74:75], v[114:115], v[62:63], v[74:75]
  v_pk_fma_f32 v[76:77], v[116:117], v[62:63], v[76:77]
  v_pk_fma_f32 v[82:83], v[122:123], v[62:63], v[82:83]
  v_pk_fma_f32 v[84:85], v[124:125], v[62:63], v[84:85]
  v_mul_f32_dpp v62, v24, v15 row_newbcast:2
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[90:91], v[130:131], v[62:63], v[90:91]
  v_pk_fma_f32 v[92:93], v[132:133], v[62:63], v[92:93]
  v_pk_fma_f32 v[98:99], v[138:139], v[62:63], v[98:99]
  v_pk_fma_f32 v[100:101], v[140:141], v[62:63], v[100:101]
  v_mul_f32_dpp v62, v24, v16 row_newbcast:0
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[70:71], v[110:111], v[62:63], v[70:71]
  v_pk_fma_f32 v[72:73], v[112:113], v[62:63], v[72:73]
  v_mul_f32_dpp v62, v24, v16 row_newbcast:1
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[78:79], v[118:119], v[62:63], v[78:79]
  v_pk_fma_f32 v[80:81], v[120:121], v[62:63], v[80:81]
  v_pk_fma_f32 v[86:87], v[126:127], v[62:63], v[86:87]
  v_pk_fma_f32 v[88:89], v[128:129], v[62:63], v[88:89]
  v_mul_f32_dpp v62, v24, v16 row_newbcast:2
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[94:95], v[134:135], v[62:63], v[94:95]
  v_pk_fma_f32 v[96:97], v[136:137], v[62:63], v[96:97]
  v_pk_fma_f32 v[102:103], v[142:143], v[62:63], v[102:103]
  v_pk_fma_f32 v[104:105], v[144:145], v[62:63], v[104:105]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[88:89], v[200:201], 0x0
  buffer_load_dwordx4 acc[8:11], v48, s[24:27], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[90:91], v[202:203], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[92:93], v[204:205], v[106:109]
  ds_read_b128 v[232:235], v2 offset:9472
  ds_read_b32 v21, v3 offset:18176
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[94:95], v[206:207], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[88:89], v[216:217], 0x0
  buffer_load_dwordx4 acc[12:15], v48, s[24:27], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[90:91], v[218:219], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[92:93], v[220:221], v[110:113]
  ds_read_b128 v[236:239], v2 offset:9536
  ds_read_b32 v22, v3 offset:18432
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[94:95], v[222:223], v[110:113]
  s_waitcnt vmcnt(17)
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[104:105], v[200:201], 0x0
  buffer_load_dwordx4 acc[24:27], v49, s[24:27], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[106:107], v[202:203], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[108:109], v[204:205], v[114:117]
  ds_read_b128 v[240:243], v2 offset:10368
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[110:111], v[206:207], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[104:105], v[216:217], 0x0
  buffer_load_dwordx4 acc[28:31], v49, s[24:27], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[106:107], v[218:219], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[108:109], v[220:221], v[118:121]
  ds_read_b128 v[244:247], v2 offset:10432
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[110:111], v[222:223], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[120:121], v[200:201], 0x0
  buffer_load_dwordx4 acc[40:43], v50, s[24:27], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[122:123], v[202:203], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[124:125], v[204:205], v[122:125]
  ds_read_b128 v[248:251], v2 offset:10496
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[126:127], v[206:207], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[120:121], v[216:217], 0x0
  buffer_load_dwordx4 acc[44:47], v50, s[24:27], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[122:123], v[218:219], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[124:125], v[220:221], v[126:129]
  ds_read_b128 v[252:255], v2 offset:10560
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[126:127], v[222:223], v[126:129]
  s_waitcnt vmcnt(17)
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[136:137], v[200:201], 0x0
  buffer_load_dwordx4 acc[56:59], v51, s[24:27], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[138:139], v[202:203], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[140:141], v[204:205], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[142:143], v[206:207], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[136:137], v[216:217], 0x0
  buffer_load_dwordx4 acc[60:63], v51, s[24:27], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[138:139], v[218:219], v[134:137]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[140:141], v[220:221], v[134:137]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[142:143], v[222:223], v[134:137]
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[152:153], v[200:201], 0x0
  buffer_load_dwordx4 acc[72:75], v52, s[24:27], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[154:155], v[202:203], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[156:157], v[204:205], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[158:159], v[206:207], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[152:153], v[216:217], 0x0
  buffer_load_dwordx4 acc[76:79], v52, s[24:27], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[154:155], v[218:219], v[142:145]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[156:157], v[220:221], v[142:145]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[158:159], v[222:223], v[142:145]
  v_mul_f32_dpp v62, v24, v17 row_newbcast:4
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[66:67], v[106:107], v[62:63], v[66:67]
  v_pk_fma_f32 v[68:69], v[108:109], v[62:63], v[68:69]
  v_mul_f32_dpp v62, v24, v17 row_newbcast:5
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[74:75], v[114:115], v[62:63], v[74:75]
  v_pk_fma_f32 v[76:77], v[116:117], v[62:63], v[76:77]
  v_pk_fma_f32 v[82:83], v[122:123], v[62:63], v[82:83]
  v_pk_fma_f32 v[84:85], v[124:125], v[62:63], v[84:85]
  v_mul_f32_dpp v62, v24, v17 row_newbcast:6
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[90:91], v[130:131], v[62:63], v[90:91]
  v_pk_fma_f32 v[92:93], v[132:133], v[62:63], v[92:93]
  v_pk_fma_f32 v[98:99], v[138:139], v[62:63], v[98:99]
  v_pk_fma_f32 v[100:101], v[140:141], v[62:63], v[100:101]
  v_mul_f32_dpp v62, v24, v18 row_newbcast:4
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[70:71], v[110:111], v[62:63], v[70:71]
  v_pk_fma_f32 v[72:73], v[112:113], v[62:63], v[72:73]
  v_mul_f32_dpp v62, v24, v18 row_newbcast:5
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[78:79], v[118:119], v[62:63], v[78:79]
  v_pk_fma_f32 v[80:81], v[120:121], v[62:63], v[80:81]
  v_pk_fma_f32 v[86:87], v[126:127], v[62:63], v[86:87]
  v_pk_fma_f32 v[88:89], v[128:129], v[62:63], v[88:89]
  v_mul_f32_dpp v62, v24, v18 row_newbcast:6
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[94:95], v[134:135], v[62:63], v[94:95]
  v_pk_fma_f32 v[96:97], v[136:137], v[62:63], v[96:97]
  v_pk_fma_f32 v[102:103], v[142:143], v[62:63], v[102:103]
  v_pk_fma_f32 v[104:105], v[144:145], v[62:63], v[104:105]
  s_add_u32 s60, 0x200, s80
  s_cmp_lt_u32 s60, s81
  s_cselect_b32 s57, s57, 0x0
  s_cselect_b32 s3, s3, 0x0
  s_add_u32 s60, 0x200, s80
  s_cmp_lt_u32 s60, s81
  s_cselect_b32 s58, s58, 0x0
  s_add_u32 s20, s20, s57
  s_addc_u32 s21, s21, 0x0
  s_add_u32 s28, s28, s3
  s_addc_u32 s29, s29, 0x0
  s_add_u32 s24, s24, s58
  s_addc_u32 s25, s25, 0x0
  s_add_u32 s92, s92, s90
  s_addc_u32 s93, s93, 0x0
  s_addk_i32 s80, 256
  s_cmp_lt_i32 s80, s81
  s_cbranch_scc0 label_actv_pi3
  s_waitcnt vmcnt(12) & lgkmcnt(0)
  s_barrier
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[0:1], v[224:225], 0x0
  buffer_load_dwordx4 acc[80:83], v48, s[92:95], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[2:3], v[226:227], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[4:5], v[228:229], v[106:109]
  buffer_load_dword v40, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x100, s50
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[6:7], v[230:231], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[0:1], v[240:241], 0x0
  buffer_load_dwordx4 acc[84:87], v48, s[92:95], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[2:3], v[242:243], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[4:5], v[244:245], v[110:113]
  buffer_load_dword v41, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x200, s50
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[6:7], v[246:247], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[16:17], v[224:225], 0x0
  buffer_load_dwordx4 acc[96:99], v49, s[92:95], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[18:19], v[226:227], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[20:21], v[228:229], v[114:117]
  buffer_load_dword v42, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x300, s50
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[22:23], v[230:231], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[16:17], v[240:241], 0x0
  buffer_load_dwordx4 acc[100:103], v49, s[92:95], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[18:19], v[242:243], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[20:21], v[244:245], v[118:121]
  buffer_load_dword v43, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x400, s50
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[22:23], v[246:247], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[32:33], v[224:225], 0x0
  buffer_load_dwordx4 acc[112:115], v50, s[92:95], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[34:35], v[226:227], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[36:37], v[228:229], v[122:125]
  buffer_load_dword v44, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x500, s50
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[38:39], v[230:231], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[32:33], v[240:241], 0x0
  buffer_load_dwordx4 acc[116:119], v50, s[92:95], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[34:35], v[242:243], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[36:37], v[244:245], v[126:129]
  buffer_load_dword v45, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x600, s50
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[38:39], v[246:247], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[48:49], v[224:225], 0x0
  buffer_load_dwordx4 acc[128:131], v51, s[92:95], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[50:51], v[226:227], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[52:53], v[228:229], v[130:133]
  buffer_load_dword v46, s[20:23], 0x0 offen lds
  s_add_u32 m0, 0x700, s50
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[54:55], v[230:231], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[48:49], v[240:241], 0x0
  buffer_load_dwordx4 acc[132:135], v51, s[92:95], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[50:51], v[242:243], v[134:137]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[52:53], v[244:245], v[134:137]
  buffer_load_dword v47, s[20:23], 0x0 offen lds
  s_add_u32 m0, s50, s76
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[54:55], v[246:247], v[134:137]
  s_waitcnt vmcnt(26)
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[64:65], v[224:225], 0x0
  buffer_load_dwordx4 acc[144:147], v52, s[92:95], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[66:67], v[226:227], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[68:69], v[228:229], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[70:71], v[230:231], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[64:65], v[240:241], 0x0
  buffer_load_dwordx4 acc[148:151], v52, s[92:95], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[66:67], v[242:243], v[142:145]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[68:69], v[244:245], v[142:145]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[70:71], v[246:247], v[142:145]
  buffer_load_dword v7, s[28:31], 0x0 offen lds
  s_add_u32 m0, 0x0, s51
  buffer_load_dword v24, v13, s[32:35], 0x0 offen
  v_mul_f32_dpp v62, v23, v19 row_newbcast:0
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[146:147], v[106:107], v[62:63], v[146:147]
  v_pk_fma_f32 v[148:149], v[108:109], v[62:63], v[148:149]
  v_mul_f32_dpp v62, v23, v19 row_newbcast:1
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[154:155], v[114:115], v[62:63], v[154:155]
  v_pk_fma_f32 v[156:157], v[116:117], v[62:63], v[156:157]
  v_pk_fma_f32 v[162:163], v[122:123], v[62:63], v[162:163]
  v_pk_fma_f32 v[164:165], v[124:125], v[62:63], v[164:165]
  v_mul_f32_dpp v62, v23, v19 row_newbcast:2
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[170:171], v[130:131], v[62:63], v[170:171]
  v_pk_fma_f32 v[172:173], v[132:133], v[62:63], v[172:173]
  v_pk_fma_f32 v[178:179], v[138:139], v[62:63], v[178:179]
  v_pk_fma_f32 v[180:181], v[140:141], v[62:63], v[180:181]
  v_mul_f32_dpp v62, v23, v20 row_newbcast:0
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[150:151], v[110:111], v[62:63], v[150:151]
  v_pk_fma_f32 v[152:153], v[112:113], v[62:63], v[152:153]
  v_mul_f32_dpp v62, v23, v20 row_newbcast:1
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[158:159], v[118:119], v[62:63], v[158:159]
  v_pk_fma_f32 v[160:161], v[120:121], v[62:63], v[160:161]
  v_pk_fma_f32 v[166:167], v[126:127], v[62:63], v[166:167]
  v_pk_fma_f32 v[168:169], v[128:129], v[62:63], v[168:169]
  v_mul_f32_dpp v62, v23, v20 row_newbcast:2
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[174:175], v[134:135], v[62:63], v[174:175]
  v_pk_fma_f32 v[176:177], v[136:137], v[62:63], v[176:177]
  v_pk_fma_f32 v[182:183], v[142:143], v[62:63], v[182:183]
  v_pk_fma_f32 v[184:185], v[144:145], v[62:63], v[184:185]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[8:9], v[232:233], 0x0
  buffer_load_dwordx4 acc[88:91], v48, s[92:95], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[10:11], v[234:235], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[12:13], v[236:237], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[14:15], v[238:239], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[8:9], v[248:249], 0x0
  buffer_load_dwordx4 acc[92:95], v48, s[92:95], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[10:11], v[250:251], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[12:13], v[252:253], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[14:15], v[254:255], v[110:113]
  s_waitcnt vmcnt(26)
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[24:25], v[232:233], 0x0
  buffer_load_dwordx4 acc[104:107], v49, s[92:95], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[26:27], v[234:235], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[28:29], v[236:237], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[30:31], v[238:239], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[24:25], v[248:249], 0x0
  buffer_load_dwordx4 acc[108:111], v49, s[92:95], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[26:27], v[250:251], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[28:29], v[252:253], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[30:31], v[254:255], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[40:41], v[232:233], 0x0
  buffer_load_dwordx4 acc[120:123], v50, s[92:95], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[42:43], v[234:235], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[44:45], v[236:237], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[46:47], v[238:239], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[40:41], v[248:249], 0x0
  buffer_load_dwordx4 acc[124:127], v50, s[92:95], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[42:43], v[250:251], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[44:45], v[252:253], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[46:47], v[254:255], v[126:129]
  s_waitcnt vmcnt(26)
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[56:57], v[232:233], 0x0
  buffer_load_dwordx4 acc[136:139], v51, s[92:95], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[58:59], v[234:235], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[60:61], v[236:237], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[62:63], v[238:239], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[56:57], v[248:249], 0x0
  buffer_load_dwordx4 acc[140:143], v51, s[92:95], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[58:59], v[250:251], v[134:137]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[60:61], v[252:253], v[134:137]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[62:63], v[254:255], v[134:137]
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[72:73], v[232:233], 0x0
  buffer_load_dwordx4 acc[152:155], v52, s[92:95], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[74:75], v[234:235], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[76:77], v[236:237], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[78:79], v[238:239], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[72:73], v[248:249], 0x0
  buffer_load_dwordx4 acc[156:159], v52, s[92:95], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[74:75], v[250:251], v[142:145]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[76:77], v[252:253], v[142:145]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[78:79], v[254:255], v[142:145]
  v_mul_f32_dpp v62, v23, v21 row_newbcast:4
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[146:147], v[106:107], v[62:63], v[146:147]
  v_pk_fma_f32 v[148:149], v[108:109], v[62:63], v[148:149]
  v_mul_f32_dpp v62, v23, v21 row_newbcast:5
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[154:155], v[114:115], v[62:63], v[154:155]
  v_pk_fma_f32 v[156:157], v[116:117], v[62:63], v[156:157]
  v_pk_fma_f32 v[162:163], v[122:123], v[62:63], v[162:163]
  v_pk_fma_f32 v[164:165], v[124:125], v[62:63], v[164:165]
  v_mul_f32_dpp v62, v23, v21 row_newbcast:6
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[170:171], v[130:131], v[62:63], v[170:171]
  v_pk_fma_f32 v[172:173], v[132:133], v[62:63], v[172:173]
  v_pk_fma_f32 v[178:179], v[138:139], v[62:63], v[178:179]
  v_pk_fma_f32 v[180:181], v[140:141], v[62:63], v[180:181]
  v_mul_f32_dpp v62, v23, v22 row_newbcast:4
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[150:151], v[110:111], v[62:63], v[150:151]
  v_pk_fma_f32 v[152:153], v[112:113], v[62:63], v[152:153]
  v_mul_f32_dpp v62, v23, v22 row_newbcast:5
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[158:159], v[118:119], v[62:63], v[158:159]
  v_pk_fma_f32 v[160:161], v[120:121], v[62:63], v[160:161]
  v_pk_fma_f32 v[166:167], v[126:127], v[62:63], v[166:167]
  v_pk_fma_f32 v[168:169], v[128:129], v[62:63], v[168:169]
  v_mul_f32_dpp v62, v23, v22 row_newbcast:6
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[174:175], v[134:135], v[62:63], v[174:175]
  v_pk_fma_f32 v[176:177], v[136:137], v[62:63], v[176:177]
  v_pk_fma_f32 v[182:183], v[142:143], v[62:63], v[182:183]
  v_pk_fma_f32 v[184:185], v[144:145], v[62:63], v[184:185]
  s_add_u32 s60, 0x100, s80
  s_cmp_lt_u32 s60, s81
  s_cselect_b32 s4, s4, 0x0
  s_add_u32 s32, s32, s4
  s_addc_u32 s33, s33, 0x0
  s_waitcnt vmcnt(12)
  s_barrier
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[80:81], v[224:225], 0x0
  buffer_load_dwordx4 acc[0:3], v48, s[24:27], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[82:83], v[226:227], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[84:85], v[228:229], v[106:109]
  buffer_load_dword v23, v11, s[32:35], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[86:87], v[230:231], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[80:81], v[240:241], 0x0
  buffer_load_dwordx4 acc[4:7], v48, s[24:27], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[82:83], v[242:243], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[84:85], v[244:245], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[86:87], v[246:247], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[96:97], v[224:225], 0x0
  buffer_load_dwordx4 acc[16:19], v49, s[24:27], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[98:99], v[226:227], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[100:101], v[228:229], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[102:103], v[230:231], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[96:97], v[240:241], 0x0
  buffer_load_dwordx4 acc[20:23], v49, s[24:27], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[98:99], v[242:243], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[100:101], v[244:245], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[102:103], v[246:247], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[112:113], v[224:225], 0x0
  buffer_load_dwordx4 acc[32:35], v50, s[24:27], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[114:115], v[226:227], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[116:117], v[228:229], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[118:119], v[230:231], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[112:113], v[240:241], 0x0
  buffer_load_dwordx4 acc[36:39], v50, s[24:27], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[114:115], v[242:243], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[116:117], v[244:245], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[118:119], v[246:247], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[128:129], v[224:225], 0x0
  buffer_load_dwordx4 acc[48:51], v51, s[24:27], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[130:131], v[226:227], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[132:133], v[228:229], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[134:135], v[230:231], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[128:129], v[240:241], 0x0
  buffer_load_dwordx4 acc[52:55], v51, s[24:27], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[130:131], v[242:243], v[134:137]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[132:133], v[244:245], v[134:137]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[134:135], v[246:247], v[134:137]
  s_waitcnt vmcnt(17)
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[144:145], v[224:225], 0x0
  buffer_load_dwordx4 acc[64:67], v52, s[24:27], 0x0 offen offset:0
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[146:147], v[226:227], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[148:149], v[228:229], v[138:141]
  ds_read_b128 v[192:195], v2 offset:0
  ds_read_b32 v15, v3 offset:8320
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[150:151], v[230:231], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[144:145], v[240:241], 0x0
  buffer_load_dwordx4 acc[68:71], v52, s[24:27], 0x0 offen offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[146:147], v[242:243], v[142:145]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[148:149], v[244:245], v[142:145]
  ds_read_b128 v[196:199], v2 offset:64
  ds_read_b32 v16, v3 offset:8576
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[150:151], v[246:247], v[142:145]
  v_mul_f32_dpp v62, v24, v19 row_newbcast:0
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[66:67], v[106:107], v[62:63], v[66:67]
  v_pk_fma_f32 v[68:69], v[108:109], v[62:63], v[68:69]
  v_mul_f32_dpp v62, v24, v19 row_newbcast:1
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[74:75], v[114:115], v[62:63], v[74:75]
  v_pk_fma_f32 v[76:77], v[116:117], v[62:63], v[76:77]
  v_pk_fma_f32 v[82:83], v[122:123], v[62:63], v[82:83]
  v_pk_fma_f32 v[84:85], v[124:125], v[62:63], v[84:85]
  v_mul_f32_dpp v62, v24, v19 row_newbcast:2
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[90:91], v[130:131], v[62:63], v[90:91]
  v_pk_fma_f32 v[92:93], v[132:133], v[62:63], v[92:93]
  v_pk_fma_f32 v[98:99], v[138:139], v[62:63], v[98:99]
  v_pk_fma_f32 v[100:101], v[140:141], v[62:63], v[100:101]
  v_mul_f32_dpp v62, v24, v20 row_newbcast:0
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[70:71], v[110:111], v[62:63], v[70:71]
  v_pk_fma_f32 v[72:73], v[112:113], v[62:63], v[72:73]
  v_mul_f32_dpp v62, v24, v20 row_newbcast:1
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[78:79], v[118:119], v[62:63], v[78:79]
  v_pk_fma_f32 v[80:81], v[120:121], v[62:63], v[80:81]
  v_pk_fma_f32 v[86:87], v[126:127], v[62:63], v[86:87]
  v_pk_fma_f32 v[88:89], v[128:129], v[62:63], v[88:89]
  v_mul_f32_dpp v62, v24, v20 row_newbcast:2
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[94:95], v[134:135], v[62:63], v[94:95]
  v_pk_fma_f32 v[96:97], v[136:137], v[62:63], v[96:97]
  v_pk_fma_f32 v[102:103], v[142:143], v[62:63], v[102:103]
  v_pk_fma_f32 v[104:105], v[144:145], v[62:63], v[104:105]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[88:89], v[232:233], 0x0
  buffer_load_dwordx4 acc[8:11], v48, s[24:27], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[90:91], v[234:235], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[92:93], v[236:237], v[106:109]
  ds_read_b128 v[200:203], v2 offset:128
  ds_read_b32 v17, v3 offset:8832
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[94:95], v[238:239], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[88:89], v[248:249], 0x0
  buffer_load_dwordx4 acc[12:15], v48, s[24:27], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[90:91], v[250:251], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[92:93], v[252:253], v[110:113]
  ds_read_b128 v[204:207], v2 offset:192
  ds_read_b32 v18, v3 offset:9088
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[94:95], v[254:255], v[110:113]
  s_waitcnt vmcnt(17)
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[104:105], v[232:233], 0x0
  buffer_load_dwordx4 acc[24:27], v49, s[24:27], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[106:107], v[234:235], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[108:109], v[236:237], v[114:117]
  ds_read_b128 v[208:211], v2 offset:1024
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[110:111], v[238:239], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[104:105], v[248:249], 0x0
  buffer_load_dwordx4 acc[28:31], v49, s[24:27], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[106:107], v[250:251], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[108:109], v[252:253], v[118:121]
  ds_read_b128 v[212:215], v2 offset:1088
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[110:111], v[254:255], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[120:121], v[232:233], 0x0
  buffer_load_dwordx4 acc[40:43], v50, s[24:27], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[122:123], v[234:235], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[124:125], v[236:237], v[122:125]
  ds_read_b128 v[216:219], v2 offset:1152
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[126:127], v[238:239], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[120:121], v[248:249], 0x0
  buffer_load_dwordx4 acc[44:47], v50, s[24:27], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[122:123], v[250:251], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[124:125], v[252:253], v[126:129]
  ds_read_b128 v[220:223], v2 offset:1216
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[126:127], v[254:255], v[126:129]
  s_waitcnt vmcnt(17)
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[136:137], v[232:233], 0x0
  buffer_load_dwordx4 acc[56:59], v51, s[24:27], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[138:139], v[234:235], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[140:141], v[236:237], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[130:133], acc[142:143], v[238:239], v[130:133]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[136:137], v[248:249], 0x0
  buffer_load_dwordx4 acc[60:63], v51, s[24:27], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[138:139], v[250:251], v[134:137]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[140:141], v[252:253], v[134:137]
  v_mfma_f32_16x16x32_fp8_fp8 v[134:137], acc[142:143], v[254:255], v[134:137]
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[152:153], v[232:233], 0x0
  buffer_load_dwordx4 acc[72:75], v52, s[24:27], 0x0 offen offset:2048
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[154:155], v[234:235], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[156:157], v[236:237], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[138:141], acc[158:159], v[238:239], v[138:141]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[152:153], v[248:249], 0x0
  buffer_load_dwordx4 acc[76:79], v52, s[24:27], 0x0 offen offset:3072
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[154:155], v[250:251], v[142:145]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[156:157], v[252:253], v[142:145]
  v_mfma_f32_16x16x32_fp8_fp8 v[142:145], acc[158:159], v[254:255], v[142:145]
  v_mul_f32_dpp v62, v24, v21 row_newbcast:4
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[66:67], v[106:107], v[62:63], v[66:67]
  v_pk_fma_f32 v[68:69], v[108:109], v[62:63], v[68:69]
  v_mul_f32_dpp v62, v24, v21 row_newbcast:5
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[74:75], v[114:115], v[62:63], v[74:75]
  v_pk_fma_f32 v[76:77], v[116:117], v[62:63], v[76:77]
  v_pk_fma_f32 v[82:83], v[122:123], v[62:63], v[82:83]
  v_pk_fma_f32 v[84:85], v[124:125], v[62:63], v[84:85]
  v_mul_f32_dpp v62, v24, v21 row_newbcast:6
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[90:91], v[130:131], v[62:63], v[90:91]
  v_pk_fma_f32 v[92:93], v[132:133], v[62:63], v[92:93]
  v_pk_fma_f32 v[98:99], v[138:139], v[62:63], v[98:99]
  v_pk_fma_f32 v[100:101], v[140:141], v[62:63], v[100:101]
  v_mul_f32_dpp v62, v24, v22 row_newbcast:4
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[70:71], v[110:111], v[62:63], v[70:71]
  v_pk_fma_f32 v[72:73], v[112:113], v[62:63], v[72:73]
  v_mul_f32_dpp v62, v24, v22 row_newbcast:5
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[78:79], v[118:119], v[62:63], v[78:79]
  v_pk_fma_f32 v[80:81], v[120:121], v[62:63], v[80:81]
  v_pk_fma_f32 v[86:87], v[126:127], v[62:63], v[86:87]
  v_pk_fma_f32 v[88:89], v[128:129], v[62:63], v[88:89]
  v_mul_f32_dpp v62, v24, v22 row_newbcast:6
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[94:95], v[134:135], v[62:63], v[94:95]
  v_pk_fma_f32 v[96:97], v[136:137], v[62:63], v[96:97]
  v_pk_fma_f32 v[102:103], v[142:143], v[62:63], v[102:103]
  v_pk_fma_f32 v[104:105], v[144:145], v[62:63], v[104:105]
  s_add_u32 s60, 0x200, s80
  s_cmp_lt_u32 s60, s81
  s_cselect_b32 s57, s57, 0x0
  s_cselect_b32 s3, s3, 0x0
  s_add_u32 s60, 0x200, s80
  s_cmp_lt_u32 s60, s81
  s_cselect_b32 s58, s58, 0x0
  s_add_u32 s20, s20, s57
  s_addc_u32 s21, s21, 0x0
  s_add_u32 s28, s28, s3
  s_addc_u32 s29, s29, 0x0
  s_add_u32 s24, s24, s58
  s_addc_u32 s25, s25, 0x0
  s_add_u32 s92, s92, s90
  s_addc_u32 s93, s93, 0x0
  s_addk_i32 s80, 256
  s_cmp_lt_i32 s80, s81
  s_cbranch_scc0 label_actv_pi3
  s_branch label_gemm0_pi3
  label_actv_pi3:
  s_mov_b32 s36, 0xffffffff
  s_mov_b32 s37, 0xffffffff
  s_mov_b64 s[60:61], 0x0
  s_cmp_lt_u32 s82, s66
  s_cselect_b64 s[20:21], s[36:37], s[60:61]
  s_cmp_lt_u32 s83, s66
  s_cselect_b64 s[22:23], s[36:37], s[60:61]
  s_cmp_lt_u32 s84, s66
  s_cselect_b64 s[24:25], s[36:37], s[60:61]
  s_cmp_lt_u32 s85, s66
  s_cselect_b64 s[26:27], s[36:37], s[60:61]
  s_cmp_lt_u32 s86, s66
  s_cselect_b64 s[28:29], s[36:37], s[60:61]
  s_cmp_lt_u32 s87, s66
  s_cselect_b64 s[30:31], s[36:37], s[60:61]
  s_cmp_lt_u32 s88, s66
  s_cselect_b64 s[32:33], s[36:37], s[60:61]
  s_cmp_lt_u32 s89, s66
  s_cselect_b64 s[34:35], s[36:37], s[60:61]
  s_waitcnt vmcnt(16)
  buffer_load_dwordx4 acc[0:3], v53, s[12:15], 0x0 offen
  v_mul_f32_e64 v62, neg(v146), s6
  v_mul_f32_e64 v63, neg(v147), s6
  v_mul_f32_e64 v64, neg(v148), s6
  v_mul_f32_e64 v65, neg(v149), s6
  v_exp_f32 v62, v62
  v_exp_f32 v63, v63
  v_exp_f32 v64, v64
  v_exp_f32 v65, v65
  buffer_load_dwordx4 acc[4:7], v54, s[12:15], 0x0 offen
  v_add_f32_sdwa v62, v62, 1.0
  v_add_f32_sdwa v63, v63, 1.0
  v_add_f32_sdwa v64, v64, 1.0
  v_add_f32_sdwa v65, v65, 1.0
  v_rcp_f32 v62, v62
  v_rcp_f32 v63, v63
  v_rcp_f32 v64, v64
  v_rcp_f32 v65, v65
  v_mul_f32 v146, v146, v62
  v_mul_f32 v147, v147, v63
  v_mul_f32 v148, v148, v64
  v_mul_f32 v149, v149, v65
  v_mul_f32 v146, v146, v66
  v_mul_f32 v147, v147, v67
  v_mul_f32 v148, v148, v68
  v_mul_f32 v149, v149, v69
  buffer_load_dwordx4 acc[8:11], v55, s[12:15], 0x0 offen
  v_mul_f32_e64 v62, neg(v150), s6
  v_mul_f32_e64 v63, neg(v151), s6
  v_mul_f32_e64 v64, neg(v152), s6
  v_mul_f32_e64 v65, neg(v153), s6
  v_exp_f32 v62, v62
  v_exp_f32 v63, v63
  v_exp_f32 v64, v64
  v_exp_f32 v65, v65
  buffer_load_dwordx4 acc[12:15], v56, s[12:15], 0x0 offen
  s_add_u32 s12, s12, s78
  s_addc_u32 s13, s13, 0x0
  v_add_f32_sdwa v62, v62, 1.0
  v_add_f32_sdwa v63, v63, 1.0
  v_add_f32_sdwa v64, v64, 1.0
  v_add_f32_sdwa v65, v65, 1.0
  v_rcp_f32 v62, v62
  v_rcp_f32 v63, v63
  v_rcp_f32 v64, v64
  v_rcp_f32 v65, v65
  v_mul_f32 v150, v150, v62
  v_mul_f32 v151, v151, v63
  v_mul_f32 v152, v152, v64
  v_mul_f32 v153, v153, v65
  v_mul_f32 v150, v150, v70
  v_mul_f32 v151, v151, v71
  v_mul_f32 v152, v152, v72
  v_mul_f32 v153, v153, v73
  s_waitcnt vmcnt(16)
  buffer_load_dwordx4 acc[16:19], v53, s[12:15], 0x0 offen
  v_mul_f32_e64 v62, neg(v154), s6
  v_mul_f32_e64 v63, neg(v155), s6
  v_mul_f32_e64 v64, neg(v156), s6
  v_mul_f32_e64 v65, neg(v157), s6
  v_exp_f32 v62, v62
  v_exp_f32 v63, v63
  v_exp_f32 v64, v64
  v_exp_f32 v65, v65
  buffer_load_dwordx4 acc[20:23], v54, s[12:15], 0x0 offen
  v_add_f32_sdwa v62, v62, 1.0
  v_add_f32_sdwa v63, v63, 1.0
  v_add_f32_sdwa v64, v64, 1.0
  v_add_f32_sdwa v65, v65, 1.0
  v_rcp_f32 v62, v62
  v_rcp_f32 v63, v63
  v_rcp_f32 v64, v64
  v_rcp_f32 v65, v65
  v_mul_f32 v154, v154, v62
  v_mul_f32 v155, v155, v63
  v_mul_f32 v156, v156, v64
  v_mul_f32 v157, v157, v65
  v_mul_f32 v154, v154, v74
  v_mul_f32 v155, v155, v75
  v_mul_f32 v156, v156, v76
  v_mul_f32 v157, v157, v77
  buffer_load_dwordx4 acc[24:27], v55, s[12:15], 0x0 offen
  v_mul_f32_e64 v62, neg(v158), s6
  v_mul_f32_e64 v63, neg(v159), s6
  v_mul_f32_e64 v64, neg(v160), s6
  v_mul_f32_e64 v65, neg(v161), s6
  v_exp_f32 v62, v62
  v_exp_f32 v63, v63
  v_exp_f32 v64, v64
  v_exp_f32 v65, v65
  buffer_load_dwordx4 acc[28:31], v56, s[12:15], 0x0 offen
  s_add_u32 s12, s12, s78
  s_addc_u32 s13, s13, 0x0
  v_add_f32_sdwa v62, v62, 1.0
  v_add_f32_sdwa v63, v63, 1.0
  v_add_f32_sdwa v64, v64, 1.0
  v_add_f32_sdwa v65, v65, 1.0
  v_rcp_f32 v62, v62
  v_rcp_f32 v63, v63
  v_rcp_f32 v64, v64
  v_rcp_f32 v65, v65
  v_mul_f32 v158, v158, v62
  v_mul_f32 v159, v159, v63
  v_mul_f32 v160, v160, v64
  v_mul_f32 v161, v161, v65
  v_mul_f32 v158, v158, v78
  v_mul_f32 v159, v159, v79
  v_mul_f32 v160, v160, v80
  v_mul_f32 v161, v161, v81
  s_waitcnt vmcnt(16)
  buffer_load_dwordx4 acc[32:35], v53, s[12:15], 0x0 offen
  v_mul_f32_e64 v62, neg(v162), s6
  v_mul_f32_e64 v63, neg(v163), s6
  v_mul_f32_e64 v64, neg(v164), s6
  v_mul_f32_e64 v65, neg(v165), s6
  v_exp_f32 v62, v62
  v_exp_f32 v63, v63
  v_exp_f32 v64, v64
  v_exp_f32 v65, v65
  buffer_load_dwordx4 acc[36:39], v54, s[12:15], 0x0 offen
  v_add_f32_sdwa v62, v62, 1.0
  v_add_f32_sdwa v63, v63, 1.0
  v_add_f32_sdwa v64, v64, 1.0
  v_add_f32_sdwa v65, v65, 1.0
  v_rcp_f32 v62, v62
  v_rcp_f32 v63, v63
  v_rcp_f32 v64, v64
  v_rcp_f32 v65, v65
  v_mul_f32 v162, v162, v62
  v_mul_f32 v163, v163, v63
  v_mul_f32 v164, v164, v64
  v_mul_f32 v165, v165, v65
  v_mul_f32 v162, v162, v82
  v_mul_f32 v163, v163, v83
  v_mul_f32 v164, v164, v84
  v_mul_f32 v165, v165, v85
  buffer_load_dwordx4 acc[40:43], v55, s[12:15], 0x0 offen
  v_mul_f32_e64 v62, neg(v166), s6
  v_mul_f32_e64 v63, neg(v167), s6
  v_mul_f32_e64 v64, neg(v168), s6
  v_mul_f32_e64 v65, neg(v169), s6
  v_exp_f32 v62, v62
  v_exp_f32 v63, v63
  v_exp_f32 v64, v64
  v_exp_f32 v65, v65
  buffer_load_dwordx4 acc[44:47], v56, s[12:15], 0x0 offen
  s_add_u32 s12, s12, s78
  s_addc_u32 s13, s13, 0x0
  v_add_f32_sdwa v62, v62, 1.0
  v_add_f32_sdwa v63, v63, 1.0
  v_add_f32_sdwa v64, v64, 1.0
  v_add_f32_sdwa v65, v65, 1.0
  v_rcp_f32 v62, v62
  v_rcp_f32 v63, v63
  v_rcp_f32 v64, v64
  v_rcp_f32 v65, v65
  v_mul_f32 v166, v166, v62
  v_mul_f32 v167, v167, v63
  v_mul_f32 v168, v168, v64
  v_mul_f32 v169, v169, v65
  v_mul_f32 v166, v166, v86
  v_mul_f32 v167, v167, v87
  v_mul_f32 v168, v168, v88
  v_mul_f32 v169, v169, v89
  s_waitcnt vmcnt(16)
  buffer_load_dwordx4 acc[48:51], v53, s[12:15], 0x0 offen
  v_mul_f32_e64 v62, neg(v170), s6
  v_mul_f32_e64 v63, neg(v171), s6
  v_mul_f32_e64 v64, neg(v172), s6
  v_mul_f32_e64 v65, neg(v173), s6
  v_exp_f32 v62, v62
  v_exp_f32 v63, v63
  v_exp_f32 v64, v64
  v_exp_f32 v65, v65
  buffer_load_dwordx4 acc[52:55], v54, s[12:15], 0x0 offen
  v_add_f32_sdwa v62, v62, 1.0
  v_add_f32_sdwa v63, v63, 1.0
  v_add_f32_sdwa v64, v64, 1.0
  v_add_f32_sdwa v65, v65, 1.0
  v_rcp_f32 v62, v62
  v_rcp_f32 v63, v63
  v_rcp_f32 v64, v64
  v_rcp_f32 v65, v65
  v_mul_f32 v170, v170, v62
  v_mul_f32 v171, v171, v63
  v_mul_f32 v172, v172, v64
  v_mul_f32 v173, v173, v65
  v_mul_f32 v170, v170, v90
  v_mul_f32 v171, v171, v91
  v_mul_f32 v172, v172, v92
  v_mul_f32 v173, v173, v93
  buffer_load_dwordx4 acc[56:59], v55, s[12:15], 0x0 offen
  v_mul_f32_e64 v62, neg(v174), s6
  v_mul_f32_e64 v63, neg(v175), s6
  v_mul_f32_e64 v64, neg(v176), s6
  v_mul_f32_e64 v65, neg(v177), s6
  v_exp_f32 v62, v62
  v_exp_f32 v63, v63
  v_exp_f32 v64, v64
  v_exp_f32 v65, v65
  buffer_load_dwordx4 acc[60:63], v56, s[12:15], 0x0 offen
  s_add_u32 s12, s12, s78
  s_addc_u32 s13, s13, 0x0
  v_add_f32_sdwa v62, v62, 1.0
  v_add_f32_sdwa v63, v63, 1.0
  v_add_f32_sdwa v64, v64, 1.0
  v_add_f32_sdwa v65, v65, 1.0
  v_rcp_f32 v62, v62
  v_rcp_f32 v63, v63
  v_rcp_f32 v64, v64
  v_rcp_f32 v65, v65
  v_mul_f32 v174, v174, v62
  v_mul_f32 v175, v175, v63
  v_mul_f32 v176, v176, v64
  v_mul_f32 v177, v177, v65
  v_mul_f32 v174, v174, v94
  v_mul_f32 v175, v175, v95
  v_mul_f32 v176, v176, v96
  v_mul_f32 v177, v177, v97
  s_waitcnt vmcnt(16)
  buffer_load_dwordx4 acc[64:67], v53, s[12:15], 0x0 offen
  v_mul_f32_e64 v62, neg(v178), s6
  v_mul_f32_e64 v63, neg(v179), s6
  v_mul_f32_e64 v64, neg(v180), s6
  v_mul_f32_e64 v65, neg(v181), s6
  v_exp_f32 v62, v62
  v_exp_f32 v63, v63
  v_exp_f32 v64, v64
  v_exp_f32 v65, v65
  buffer_load_dwordx4 acc[68:71], v54, s[12:15], 0x0 offen
  v_add_f32_sdwa v62, v62, 1.0
  v_add_f32_sdwa v63, v63, 1.0
  v_add_f32_sdwa v64, v64, 1.0
  v_add_f32_sdwa v65, v65, 1.0
  v_rcp_f32 v62, v62
  v_rcp_f32 v63, v63
  v_rcp_f32 v64, v64
  v_rcp_f32 v65, v65
  v_mul_f32 v178, v178, v62
  v_mul_f32 v179, v179, v63
  v_mul_f32 v180, v180, v64
  v_mul_f32 v181, v181, v65
  v_mul_f32 v178, v178, v98
  v_mul_f32 v179, v179, v99
  v_mul_f32 v180, v180, v100
  v_mul_f32 v181, v181, v101
  buffer_load_dwordx4 acc[72:75], v55, s[12:15], 0x0 offen
  v_mul_f32_e64 v62, neg(v182), s6
  v_mul_f32_e64 v63, neg(v183), s6
  v_mul_f32_e64 v64, neg(v184), s6
  v_mul_f32_e64 v65, neg(v185), s6
  v_exp_f32 v62, v62
  v_exp_f32 v63, v63
  v_exp_f32 v64, v64
  v_exp_f32 v65, v65
  buffer_load_dwordx4 acc[76:79], v56, s[12:15], 0x0 offen
  v_add_f32_sdwa v62, v62, 1.0
  v_add_f32_sdwa v63, v63, 1.0
  v_add_f32_sdwa v64, v64, 1.0
  v_add_f32_sdwa v65, v65, 1.0
  v_rcp_f32 v62, v62
  v_rcp_f32 v63, v63
  v_rcp_f32 v64, v64
  v_rcp_f32 v65, v65
  v_mul_f32 v182, v182, v62
  v_mul_f32 v183, v183, v63
  v_mul_f32 v184, v184, v64
  v_mul_f32 v185, v185, v65
  v_mul_f32 v182, v182, v102
  v_mul_f32 v183, v183, v103
  v_mul_f32 v184, v184, v104
  v_mul_f32 v185, v185, v105
  v_lshlrev_b32 v62, 0x2, v0
  s_mul_i32 s60, s82, s71
  v_add_u32_e64 v82, v62, s60
  v_mov_b32 v83, 0x0
  s_mul_i32 s60, s83, s71
  v_add_u32_e64 v84, v62, s60
  v_mov_b32 v85, 0x0
  s_mul_i32 s60, s84, s71
  v_add_u32_e64 v86, v62, s60
  v_mov_b32 v87, 0x0
  s_mul_i32 s60, s85, s71
  v_add_u32_e64 v88, v62, s60
  v_mov_b32 v89, 0x0
  s_mul_i32 s60, s86, s71
  v_add_u32_e64 v90, v62, s60
  v_mov_b32 v91, 0x0
  s_mul_i32 s60, s87, s71
  v_add_u32_e64 v92, v62, s60
  v_mov_b32 v93, 0x0
  s_mul_i32 s60, s88, s71
  v_add_u32_e64 v94, v62, s60
  v_mov_b32 v95, 0x0
  s_mul_i32 s60, s89, s71
  v_add_u32_e64 v96, v62, s60
  v_mov_b32 v97, 0x0
  buffer_load_dword v23, v6, s[16:19], 0x0 offen
  v_mov_b32 v28, 0x358637bd
  v_mov_b32 v29, 0x358637bd
  v_max3_f32 v28, abs(v146), abs(v147), v28
  v_max3_f32 v28, abs(v148), abs(v149), v28
  v_max3_f32 v29, abs(v150), abs(v151), v29
  v_max3_f32 v29, abs(v152), abs(v153), v29
  v_max3_f32 v28, abs(v154), abs(v155), v28
  v_max3_f32 v28, abs(v156), abs(v157), v28
  v_max3_f32 v29, abs(v158), abs(v159), v29
  v_max3_f32 v29, abs(v160), abs(v161), v29
  v_lshlrev_b32 v62, 0x3, v0
  s_mul_i32 s60, 0x200, s7
  v_add_u32 v62, s60, v62
  ds_write_b64 v62, v[28:29] offset:18688
  s_waitcnt lgkmcnt(0)
  s_barrier
  v_and_b32 v62, 0xf, v0
  v_lshlrev_b32 v62, 0x3, v62
  ds_read_b64 v[98:99], v62 offset:18688
  ds_read_b64 v[100:101], v62 offset:18816
  ds_read_b64 v[102:103], v62 offset:18944
  ds_read_b64 v[104:105], v62 offset:19072
  ds_read_b64 v[106:107], v62 offset:19200
  ds_read_b64 v[108:109], v62 offset:19328
  ds_read_b64 v[110:111], v62 offset:19456
  ds_read_b64 v[112:113], v62 offset:19584
  ds_read_b64 v[114:115], v62 offset:19712
  ds_read_b64 v[116:117], v62 offset:19840
  ds_read_b64 v[118:119], v62 offset:19968
  ds_read_b64 v[120:121], v62 offset:20096
  ds_read_b64 v[122:123], v62 offset:20224
  ds_read_b64 v[124:125], v62 offset:20352
  ds_read_b64 v[126:127], v62 offset:20480
  ds_read_b64 v[128:129], v62 offset:20608
  s_waitcnt lgkmcnt(0)
  v_max3_f32 v28, abs(v98), abs(v100), v28
  v_max3_f32 v29, abs(v99), abs(v101), v29
  v_max3_f32 v28, abs(v102), abs(v104), v28
  v_max3_f32 v29, abs(v103), abs(v105), v29
  v_max3_f32 v28, abs(v106), abs(v108), v28
  v_max3_f32 v29, abs(v107), abs(v109), v29
  v_max3_f32 v28, abs(v110), abs(v112), v28
  v_max3_f32 v29, abs(v111), abs(v113), v29
  v_max3_f32 v28, abs(v114), abs(v116), v28
  v_max3_f32 v29, abs(v115), abs(v117), v29
  v_max3_f32 v28, abs(v118), abs(v120), v28
  v_max3_f32 v29, abs(v119), abs(v121), v29
  v_max3_f32 v28, abs(v122), abs(v124), v28
  v_max3_f32 v29, abs(v123), abs(v125), v29
  v_max3_f32 v28, abs(v126), abs(v128), v28
  v_max3_f32 v29, abs(v127), abs(v129), v29
  v_rcp_f32 v28, v28
  v_rcp_f32 v29, v29
  v_mov_b32 v62, 0x43700000
  v_mul_f32 v28, v62, v28
  v_mul_f32 v29, v62, v29
  v_mul_f32 v146, v28, v146
  v_mul_f32 v147, v28, v147
  v_mul_f32 v148, v28, v148
  v_mul_f32 v149, v28, v149
  v_cvt_pk_fp8_f32 v146, v146, v147 op_sel:[0, 0, 0]
  v_cvt_pk_fp8_f32 v146, v148, v149 op_sel:[0, 0, 1]
  v_mul_f32 v150, v29, v150
  v_mul_f32 v151, v29, v151
  v_mul_f32 v152, v29, v152
  v_mul_f32 v153, v29, v153
  v_cvt_pk_fp8_f32 v147, v150, v151 op_sel:[0, 0, 0]
  v_cvt_pk_fp8_f32 v147, v152, v153 op_sel:[0, 0, 1]
  v_mul_f32 v154, v28, v154
  v_mul_f32 v155, v28, v155
  v_mul_f32 v156, v28, v156
  v_mul_f32 v157, v28, v157
  v_cvt_pk_fp8_f32 v148, v154, v155 op_sel:[0, 0, 0]
  v_cvt_pk_fp8_f32 v148, v156, v157 op_sel:[0, 0, 1]
  v_mul_f32 v158, v29, v158
  v_mul_f32 v159, v29, v159
  v_mul_f32 v160, v29, v160
  v_mul_f32 v161, v29, v161
  v_cvt_pk_fp8_f32 v149, v158, v159 op_sel:[0, 0, 0]
  v_cvt_pk_fp8_f32 v149, v160, v161 op_sel:[0, 0, 1]
  v_rcp_f32 v34, v28
  v_rcp_f32 v35, v29
  v_mov_b32 v30, 0x358637bd
  v_mov_b32 v31, 0x358637bd
  v_max3_f32 v30, abs(v162), abs(v163), v30
  v_max3_f32 v30, abs(v164), abs(v165), v30
  v_max3_f32 v31, abs(v166), abs(v167), v31
  v_max3_f32 v31, abs(v168), abs(v169), v31
  v_max3_f32 v30, abs(v170), abs(v171), v30
  v_max3_f32 v30, abs(v172), abs(v173), v30
  v_max3_f32 v31, abs(v174), abs(v175), v31
  v_max3_f32 v31, abs(v176), abs(v177), v31
  v_lshlrev_b32 v62, 0x3, v0
  s_mul_i32 s60, 0x200, s7
  v_add_u32 v62, s60, v62
  ds_write_b64 v62, v[30:31] offset:18688
  s_waitcnt lgkmcnt(0)
  s_barrier
  v_and_b32 v62, 0xf, v0
  v_lshlrev_b32 v62, 0x3, v62
  ds_read_b64 v[98:99], v62 offset:18688
  ds_read_b64 v[100:101], v62 offset:18816
  ds_read_b64 v[102:103], v62 offset:18944
  ds_read_b64 v[104:105], v62 offset:19072
  ds_read_b64 v[106:107], v62 offset:19200
  ds_read_b64 v[108:109], v62 offset:19328
  ds_read_b64 v[110:111], v62 offset:19456
  ds_read_b64 v[112:113], v62 offset:19584
  ds_read_b64 v[114:115], v62 offset:19712
  ds_read_b64 v[116:117], v62 offset:19840
  ds_read_b64 v[118:119], v62 offset:19968
  ds_read_b64 v[120:121], v62 offset:20096
  ds_read_b64 v[122:123], v62 offset:20224
  ds_read_b64 v[124:125], v62 offset:20352
  ds_read_b64 v[126:127], v62 offset:20480
  ds_read_b64 v[128:129], v62 offset:20608
  s_waitcnt lgkmcnt(0)
  v_max3_f32 v30, abs(v98), abs(v100), v30
  v_max3_f32 v31, abs(v99), abs(v101), v31
  v_max3_f32 v30, abs(v102), abs(v104), v30
  v_max3_f32 v31, abs(v103), abs(v105), v31
  v_max3_f32 v30, abs(v106), abs(v108), v30
  v_max3_f32 v31, abs(v107), abs(v109), v31
  v_max3_f32 v30, abs(v110), abs(v112), v30
  v_max3_f32 v31, abs(v111), abs(v113), v31
  v_max3_f32 v30, abs(v114), abs(v116), v30
  v_max3_f32 v31, abs(v115), abs(v117), v31
  v_max3_f32 v30, abs(v118), abs(v120), v30
  v_max3_f32 v31, abs(v119), abs(v121), v31
  v_max3_f32 v30, abs(v122), abs(v124), v30
  v_max3_f32 v31, abs(v123), abs(v125), v31
  v_max3_f32 v30, abs(v126), abs(v128), v30
  v_max3_f32 v31, abs(v127), abs(v129), v31
  v_rcp_f32 v30, v30
  v_rcp_f32 v31, v31
  v_mov_b32 v62, 0x43700000
  v_mul_f32 v30, v62, v30
  v_mul_f32 v31, v62, v31
  v_mul_f32 v162, v30, v162
  v_mul_f32 v163, v30, v163
  v_mul_f32 v164, v30, v164
  v_mul_f32 v165, v30, v165
  v_cvt_pk_fp8_f32 v150, v162, v163 op_sel:[0, 0, 0]
  v_cvt_pk_fp8_f32 v150, v164, v165 op_sel:[0, 0, 1]
  v_mul_f32 v166, v31, v166
  v_mul_f32 v167, v31, v167
  v_mul_f32 v168, v31, v168
  v_mul_f32 v169, v31, v169
  v_cvt_pk_fp8_f32 v151, v166, v167 op_sel:[0, 0, 0]
  v_cvt_pk_fp8_f32 v151, v168, v169 op_sel:[0, 0, 1]
  v_mul_f32 v170, v30, v170
  v_mul_f32 v171, v30, v171
  v_mul_f32 v172, v30, v172
  v_mul_f32 v173, v30, v173
  v_cvt_pk_fp8_f32 v152, v170, v171 op_sel:[0, 0, 0]
  v_cvt_pk_fp8_f32 v152, v172, v173 op_sel:[0, 0, 1]
  v_mul_f32 v174, v31, v174
  v_mul_f32 v175, v31, v175
  v_mul_f32 v176, v31, v176
  v_mul_f32 v177, v31, v177
  v_cvt_pk_fp8_f32 v153, v174, v175 op_sel:[0, 0, 0]
  v_cvt_pk_fp8_f32 v153, v176, v177 op_sel:[0, 0, 1]
  v_rcp_f32 v36, v30
  v_rcp_f32 v37, v31
  v_mov_b32 v32, 0x358637bd
  v_mov_b32 v33, 0x358637bd
  v_max3_f32 v32, abs(v178), abs(v179), v32
  v_max3_f32 v32, abs(v180), abs(v181), v32
  v_max3_f32 v33, abs(v182), abs(v183), v33
  v_max3_f32 v33, abs(v184), abs(v185), v33
  v_lshlrev_b32 v62, 0x3, v0
  s_mul_i32 s60, 0x200, s7
  v_add_u32 v62, s60, v62
  ds_write_b64 v62, v[32:33] offset:18688
  s_waitcnt lgkmcnt(0)
  s_barrier
  v_and_b32 v62, 0xf, v0
  v_lshlrev_b32 v62, 0x3, v62
  ds_read_b64 v[98:99], v62 offset:18688
  ds_read_b64 v[100:101], v62 offset:18816
  ds_read_b64 v[102:103], v62 offset:18944
  ds_read_b64 v[104:105], v62 offset:19072
  ds_read_b64 v[106:107], v62 offset:19200
  ds_read_b64 v[108:109], v62 offset:19328
  ds_read_b64 v[110:111], v62 offset:19456
  ds_read_b64 v[112:113], v62 offset:19584
  ds_read_b64 v[114:115], v62 offset:19712
  ds_read_b64 v[116:117], v62 offset:19840
  ds_read_b64 v[118:119], v62 offset:19968
  ds_read_b64 v[120:121], v62 offset:20096
  ds_read_b64 v[122:123], v62 offset:20224
  ds_read_b64 v[124:125], v62 offset:20352
  ds_read_b64 v[126:127], v62 offset:20480
  ds_read_b64 v[128:129], v62 offset:20608
  s_waitcnt lgkmcnt(0)
  v_max3_f32 v32, abs(v98), abs(v100), v32
  v_max3_f32 v33, abs(v99), abs(v101), v33
  v_max3_f32 v32, abs(v102), abs(v104), v32
  v_max3_f32 v33, abs(v103), abs(v105), v33
  v_max3_f32 v32, abs(v106), abs(v108), v32
  v_max3_f32 v33, abs(v107), abs(v109), v33
  v_max3_f32 v32, abs(v110), abs(v112), v32
  v_max3_f32 v33, abs(v111), abs(v113), v33
  v_max3_f32 v32, abs(v114), abs(v116), v32
  v_max3_f32 v33, abs(v115), abs(v117), v33
  v_max3_f32 v32, abs(v118), abs(v120), v32
  v_max3_f32 v33, abs(v119), abs(v121), v33
  v_max3_f32 v32, abs(v122), abs(v124), v32
  v_max3_f32 v33, abs(v123), abs(v125), v33
  v_max3_f32 v32, abs(v126), abs(v128), v32
  v_max3_f32 v33, abs(v127), abs(v129), v33
  v_rcp_f32 v32, v32
  v_rcp_f32 v33, v33
  v_mov_b32 v62, 0x43700000
  v_mul_f32 v32, v62, v32
  v_mul_f32 v33, v62, v33
  v_mul_f32 v178, v32, v178
  v_mul_f32 v179, v32, v179
  v_mul_f32 v180, v32, v180
  v_mul_f32 v181, v32, v181
  v_cvt_pk_fp8_f32 v154, v178, v179 op_sel:[0, 0, 0]
  v_cvt_pk_fp8_f32 v154, v180, v181 op_sel:[0, 0, 1]
  v_mul_f32 v182, v33, v182
  v_mul_f32 v183, v33, v183
  v_mul_f32 v184, v33, v184
  v_mul_f32 v185, v33, v185
  v_cvt_pk_fp8_f32 v155, v182, v183 op_sel:[0, 0, 0]
  v_cvt_pk_fp8_f32 v155, v184, v185 op_sel:[0, 0, 1]
  v_rcp_f32 v38, v32
  v_rcp_f32 v39, v33
  v_lshrrev_b32 v62, 0x5, v0
  v_lshlrev_b32 v63, 0x5, v62
  v_and_b32 v62, 0x1f, v0
  v_lshrrev_b32 v64, 0x4, v62
  v_add_u32 v63, v64, v63
  v_and_b32 v62, 0xf, v0
  v_lshlrev_b32 v62, 0x1, v62
  v_add_u32 v63, v62, v63
  v_lshlrev_b32 v62, 0x2, v63
  s_mul_i32 s60, 0x100, s7
  v_add_u32_e64 v62, v62, s60
  ds_write_b32 v62, v146 offset:20736
  ds_write_b32 v62, v147 offset:25856
  ds_write_b32 v62, v148 offset:21760
  ds_write_b32 v62, v149 offset:26880
  ds_write_b32 v62, v150 offset:22784
  ds_write_b32 v62, v151 offset:27904
  ds_write_b32 v62, v152 offset:23808
  ds_write_b32 v62, v153 offset:28928
  ds_write_b32 v62, v154 offset:24832
  ds_write_b32 v62, v155 offset:29952
  s_waitcnt lgkmcnt(0)
  s_barrier
  v_lshrrev_b32 v62, 0x4, v0
  v_lshlrev_b32 v63, 0x6, v62
  v_and_b32 v62, 0xf, v0
  v_lshlrev_b32 v62, 0x1, v62
  v_add_u32 v63, v62, v63
  v_lshlrev_b32 v62, 0x2, v63
  ds_read_b64 v[146:147], v62 offset:20736
  ds_read_b64 v[148:149], v62 offset:20864
  ds_read_b64 v[150:151], v62 offset:21760
  ds_read_b64 v[152:153], v62 offset:21888
  ds_read_b64 v[154:155], v62 offset:22784
  ds_read_b64 v[156:157], v62 offset:22912
  ds_read_b64 v[158:159], v62 offset:23808
  ds_read_b64 v[160:161], v62 offset:23936
  ds_read_b64 v[162:163], v62 offset:24832
  ds_read_b64 v[164:165], v62 offset:24960
  ds_read_b64 v[166:167], v62 offset:25856
  ds_read_b64 v[168:169], v62 offset:25984
  ds_read_b64 v[170:171], v62 offset:26880
  ds_read_b64 v[172:173], v62 offset:27008
  ds_read_b64 v[174:175], v62 offset:27904
  ds_read_b64 v[176:177], v62 offset:28032
  ds_read_b64 v[178:179], v62 offset:28928
  ds_read_b64 v[180:181], v62 offset:29056
  ds_read_b64 v[182:183], v62 offset:29952
  ds_read_b64 v[184:185], v62 offset:30080
  s_add_u32 s12, s12, s56
  s_addc_u32 s13, s13, 0x0
  s_add_u32 s16, s16, s79
  s_addc_u32 s17, s17, 0x0
  s_waitcnt lgkmcnt(0)
  s_barrier
  v_mov_b32 v192, 0x0
  v_mov_b32 v224, 0x0
  v_mov_b32 v193, 0x0
  v_mov_b32 v225, 0x0
  v_mov_b32 v194, 0x0
  v_mov_b32 v226, 0x0
  v_mov_b32 v195, 0x0
  v_mov_b32 v227, 0x0
  v_mov_b32 v196, 0x0
  v_mov_b32 v228, 0x0
  v_mov_b32 v197, 0x0
  v_mov_b32 v229, 0x0
  v_mov_b32 v198, 0x0
  v_mov_b32 v230, 0x0
  v_mov_b32 v199, 0x0
  v_mov_b32 v231, 0x0
  v_mov_b32 v200, 0x0
  v_mov_b32 v232, 0x0
  v_mov_b32 v201, 0x0
  v_mov_b32 v233, 0x0
  v_mov_b32 v202, 0x0
  v_mov_b32 v234, 0x0
  v_mov_b32 v203, 0x0
  v_mov_b32 v235, 0x0
  v_mov_b32 v204, 0x0
  v_mov_b32 v236, 0x0
  v_mov_b32 v205, 0x0
  v_mov_b32 v237, 0x0
  v_mov_b32 v206, 0x0
  v_mov_b32 v238, 0x0
  v_mov_b32 v207, 0x0
  v_mov_b32 v239, 0x0
  ds_write_b64 v4, v[192:193] offset:20736
  ds_write_b64 v4, v[194:195] offset:29440
  ds_write_b64 v4, v[196:197] offset:22912
  ds_write_b64 v4, v[198:199] offset:31616
  ds_write_b64 v4, v[200:201] offset:25088
  ds_write_b64 v4, v[202:203] offset:33792
  ds_write_b64 v4, v[204:205] offset:27264
  ds_write_b64 v4, v[206:207] offset:35968
  s_mov_b32 s80, 0x0
  s_waitcnt vmcnt(0) & expcnt(0) & lgkmcnt(0)
  label_gemm2_pi3:
  s_waitcnt vmcnt(32) & lgkmcnt(0)
  s_barrier
  v_mfma_f32_16x16x32_fp8_fp8 v[192:195], acc[0:1], v[146:147], 0x0
  buffer_load_dwordx4 acc[80:83], v53, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[192:195], acc[2:3], v[148:149], v[192:195]
  ds_read_b32 v66, v5 offset:20736
  ds_read_b32 v67, v5 offset:25088
  v_mfma_f32_16x16x32_fp8_fp8 v[196:199], acc[0:1], v[166:167], 0x0
  buffer_load_dword v24, v6, s[16:19], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[196:199], acc[2:3], v[168:169], v[196:199]
  ds_read_b32 v68, v5 offset:20768
  ds_read_b32 v69, v5 offset:25120
  v_mfma_f32_16x16x32_fp8_fp8 v[200:203], acc[4:5], v[146:147], 0x0
  buffer_load_dwordx4 acc[84:87], v54, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[200:203], acc[6:7], v[148:149], v[200:203]
  ds_read_b32 v70, v5 offset:20800
  ds_read_b32 v71, v5 offset:25152
  v_mfma_f32_16x16x32_fp8_fp8 v[204:207], acc[4:5], v[166:167], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[204:207], acc[6:7], v[168:169], v[204:207]
  ds_read_b32 v72, v5 offset:20832
  ds_read_b32 v73, v5 offset:25184
  v_mfma_f32_16x16x32_fp8_fp8 v[208:211], acc[8:9], v[146:147], 0x0
  buffer_load_dwordx4 acc[88:91], v55, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[208:211], acc[10:11], v[148:149], v[208:211]
  ds_read_b32 v74, v5 offset:29440
  ds_read_b32 v75, v5 offset:33792
  v_mfma_f32_16x16x32_fp8_fp8 v[212:215], acc[8:9], v[166:167], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[212:215], acc[10:11], v[168:169], v[212:215]
  ds_read_b32 v76, v5 offset:29472
  ds_read_b32 v77, v5 offset:33824
  v_mfma_f32_16x16x32_fp8_fp8 v[216:219], acc[12:13], v[146:147], 0x0
  buffer_load_dwordx4 acc[92:95], v56, s[12:15], 0x0 offen
  s_add_u32 s12, s12, s78
  s_addc_u32 s13, s13, 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[216:219], acc[14:15], v[148:149], v[216:219]
  ds_read_b32 v78, v5 offset:29504
  ds_read_b32 v79, v5 offset:33856
  v_mfma_f32_16x16x32_fp8_fp8 v[220:223], acc[12:13], v[166:167], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[220:223], acc[14:15], v[168:169], v[220:223]
  ds_read_b32 v80, v5 offset:29536
  ds_read_b32 v81, v5 offset:33888
  v_mul_f32_dpp v62, v23, v34 row_newbcast:0
  v_mov_b32 v63, v62
  v_pk_mul_f32 v[192:193], v[62:63], v[192:193]
  v_pk_mul_f32 v[194:195], v[62:63], v[194:195]
  v_pk_mul_f32 v[200:201], v[62:63], v[200:201]
  v_pk_mul_f32 v[202:203], v[62:63], v[202:203]
  v_mul_f32_dpp v62, v23, v34 row_newbcast:1
  v_mov_b32 v63, v62
  v_pk_mul_f32 v[208:209], v[62:63], v[208:209]
  v_pk_mul_f32 v[210:211], v[62:63], v[210:211]
  v_pk_mul_f32 v[216:217], v[62:63], v[216:217]
  v_pk_mul_f32 v[218:219], v[62:63], v[218:219]
  v_mul_f32_dpp v62, v23, v35 row_newbcast:0
  v_mov_b32 v63, v62
  v_pk_mul_f32 v[196:197], v[62:63], v[196:197]
  v_pk_mul_f32 v[198:199], v[62:63], v[198:199]
  v_pk_mul_f32 v[204:205], v[62:63], v[204:205]
  v_pk_mul_f32 v[206:207], v[62:63], v[206:207]
  v_mul_f32_dpp v62, v23, v35 row_newbcast:1
  v_mov_b32 v63, v62
  v_pk_mul_f32 v[212:213], v[62:63], v[212:213]
  v_pk_mul_f32 v[214:215], v[62:63], v[214:215]
  v_pk_mul_f32 v[220:221], v[62:63], v[220:221]
  v_pk_mul_f32 v[222:223], v[62:63], v[222:223]
  s_waitcnt vmcnt(33)
  v_mfma_f32_16x16x32_fp8_fp8 v[98:101], acc[16:17], v[150:151], 0x0
  buffer_load_dwordx4 acc[96:99], v53, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[98:101], acc[18:19], v[152:153], v[98:101]
  v_mfma_f32_16x16x32_fp8_fp8 v[102:105], acc[16:17], v[170:171], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[102:105], acc[18:19], v[172:173], v[102:105]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[20:21], v[150:151], 0x0
  buffer_load_dwordx4 acc[100:103], v54, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[22:23], v[152:153], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[20:21], v[170:171], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[22:23], v[172:173], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[24:25], v[150:151], 0x0
  buffer_load_dwordx4 acc[104:107], v55, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[26:27], v[152:153], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[24:25], v[170:171], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[26:27], v[172:173], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[28:29], v[150:151], 0x0
  buffer_load_dwordx4 acc[108:111], v56, s[12:15], 0x0 offen
  s_add_u32 s12, s12, s78
  s_addc_u32 s13, s13, 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[30:31], v[152:153], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[28:29], v[170:171], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[30:31], v[172:173], v[126:129]
  s_waitcnt vmcnt(33)
  v_mfma_f32_16x16x32_fp8_fp8 v[98:101], acc[32:33], v[154:155], v[98:101]
  buffer_load_dwordx4 acc[112:115], v53, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[98:101], acc[34:35], v[156:157], v[98:101]
  ds_write_b64 v4, v[224:225] offset:38144
  v_mfma_f32_16x16x32_fp8_fp8 v[102:105], acc[32:33], v[174:175], v[102:105]
  v_mfma_f32_16x16x32_fp8_fp8 v[102:105], acc[34:35], v[176:177], v[102:105]
  ds_write_b64 v4, v[226:227] offset:46848
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[36:37], v[154:155], v[106:109]
  buffer_load_dwordx4 acc[116:119], v54, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[38:39], v[156:157], v[106:109]
  ds_write_b64 v4, v[228:229] offset:40320
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[36:37], v[174:175], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[38:39], v[176:177], v[110:113]
  ds_write_b64 v4, v[230:231] offset:49024
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[40:41], v[154:155], v[114:117]
  buffer_load_dwordx4 acc[120:123], v55, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[42:43], v[156:157], v[114:117]
  ds_write_b64 v4, v[232:233] offset:42496
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[40:41], v[174:175], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[42:43], v[176:177], v[118:121]
  ds_write_b64 v4, v[234:235] offset:51200
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[44:45], v[154:155], v[122:125]
  buffer_load_dwordx4 acc[124:127], v56, s[12:15], 0x0 offen
  s_add_u32 s12, s12, s78
  s_addc_u32 s13, s13, 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[46:47], v[156:157], v[122:125]
  ds_write_b64 v4, v[236:237] offset:44672
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[44:45], v[174:175], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[46:47], v[176:177], v[126:129]
  ds_write_b64 v4, v[238:239] offset:53376
  v_mul_f32_dpp v62, v23, v36 row_newbcast:2
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[192:193], v[98:99], v[62:63], v[192:193]
  v_pk_fma_f32 v[194:195], v[100:101], v[62:63], v[194:195]
  v_pk_fma_f32 v[200:201], v[106:107], v[62:63], v[200:201]
  v_pk_fma_f32 v[202:203], v[108:109], v[62:63], v[202:203]
  v_mul_f32_dpp v62, v23, v36 row_newbcast:3
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[208:209], v[114:115], v[62:63], v[208:209]
  v_pk_fma_f32 v[210:211], v[116:117], v[62:63], v[210:211]
  v_pk_fma_f32 v[216:217], v[122:123], v[62:63], v[216:217]
  v_pk_fma_f32 v[218:219], v[124:125], v[62:63], v[218:219]
  v_mul_f32_dpp v62, v23, v37 row_newbcast:2
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[196:197], v[102:103], v[62:63], v[196:197]
  v_pk_fma_f32 v[198:199], v[104:105], v[62:63], v[198:199]
  v_pk_fma_f32 v[204:205], v[110:111], v[62:63], v[204:205]
  v_pk_fma_f32 v[206:207], v[112:113], v[62:63], v[206:207]
  v_mul_f32_dpp v62, v23, v37 row_newbcast:3
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[212:213], v[118:119], v[62:63], v[212:213]
  v_pk_fma_f32 v[214:215], v[120:121], v[62:63], v[214:215]
  v_pk_fma_f32 v[220:221], v[126:127], v[62:63], v[220:221]
  v_pk_fma_f32 v[222:223], v[128:129], v[62:63], v[222:223]
  s_waitcnt vmcnt(33)
  v_mfma_f32_16x16x32_fp8_fp8 v[98:101], acc[48:49], v[158:159], 0x0
  buffer_load_dwordx4 acc[128:131], v53, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[98:101], acc[50:51], v[160:161], v[98:101]
  v_mfma_f32_16x16x32_fp8_fp8 v[102:105], acc[48:49], v[178:179], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[102:105], acc[50:51], v[180:181], v[102:105]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[52:53], v[158:159], 0x0
  buffer_load_dwordx4 acc[132:135], v54, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[54:55], v[160:161], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[52:53], v[178:179], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[54:55], v[180:181], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[56:57], v[158:159], 0x0
  buffer_load_dwordx4 acc[136:139], v55, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[58:59], v[160:161], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[56:57], v[178:179], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[58:59], v[180:181], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[60:61], v[158:159], 0x0
  buffer_load_dwordx4 acc[140:143], v56, s[12:15], 0x0 offen
  s_add_u32 s12, s12, s78
  s_addc_u32 s13, s13, 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[62:63], v[160:161], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[60:61], v[178:179], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[62:63], v[180:181], v[126:129]
  s_waitcnt vmcnt(33)
  v_mfma_f32_16x16x32_fp8_fp8 v[98:101], acc[64:65], v[162:163], v[98:101]
  buffer_load_dwordx4 acc[144:147], v53, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[98:101], acc[66:67], v[164:165], v[98:101]
  v_mfma_f32_16x16x32_fp8_fp8 v[102:105], acc[64:65], v[182:183], v[102:105]
  v_mfma_f32_16x16x32_fp8_fp8 v[102:105], acc[66:67], v[184:185], v[102:105]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[68:69], v[162:163], v[106:109]
  buffer_load_dwordx4 acc[148:151], v54, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[70:71], v[164:165], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[68:69], v[182:183], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[70:71], v[184:185], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[72:73], v[162:163], v[114:117]
  buffer_load_dwordx4 acc[152:155], v55, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[74:75], v[164:165], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[72:73], v[182:183], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[74:75], v[184:185], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[76:77], v[162:163], v[122:125]
  buffer_load_dwordx4 acc[156:159], v56, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[78:79], v[164:165], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[76:77], v[182:183], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[78:79], v[184:185], v[126:129]
  v_mul_f32_dpp v62, v23, v38 row_newbcast:4
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[192:193], v[98:99], v[62:63], v[192:193]
  v_pk_fma_f32 v[194:195], v[100:101], v[62:63], v[194:195]
  v_pk_fma_f32 v[200:201], v[106:107], v[62:63], v[200:201]
  v_pk_fma_f32 v[202:203], v[108:109], v[62:63], v[202:203]
  v_mul_f32_dpp v62, v23, v38 row_newbcast:5
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[208:209], v[114:115], v[62:63], v[208:209]
  v_pk_fma_f32 v[210:211], v[116:117], v[62:63], v[210:211]
  v_pk_fma_f32 v[216:217], v[122:123], v[62:63], v[216:217]
  v_pk_fma_f32 v[218:219], v[124:125], v[62:63], v[218:219]
  v_mul_f32_dpp v62, v23, v39 row_newbcast:4
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[196:197], v[102:103], v[62:63], v[196:197]
  v_pk_fma_f32 v[198:199], v[104:105], v[62:63], v[198:199]
  v_pk_fma_f32 v[204:205], v[110:111], v[62:63], v[204:205]
  v_pk_fma_f32 v[206:207], v[112:113], v[62:63], v[206:207]
  v_mul_f32_dpp v62, v23, v39 row_newbcast:5
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[212:213], v[118:119], v[62:63], v[212:213]
  v_pk_fma_f32 v[214:215], v[120:121], v[62:63], v[214:215]
  v_pk_fma_f32 v[220:221], v[126:127], v[62:63], v[220:221]
  v_pk_fma_f32 v[222:223], v[128:129], v[62:63], v[222:223]
  s_add_u32 s60, 0x200, s80
  s_cmp_lt_u32 s60, s81
  s_cselect_b32 s56, s56, 0x0
  s_cselect_b32 s78, s78, 0x0
  s_cselect_b32 s79, s79, 0x0
  s_add_u32 s12, s12, s56
  s_addc_u32 s13, s13, 0x0
  s_add_u32 s16, s16, s79
  s_addc_u32 s17, s17, 0x0
  v_mov_b32 v62, v25
  v_mov_b32 v63, v25
  v_pk_mul_f32 v[192:193], v[62:63], v[192:193]
  v_pk_mul_f32 v[194:195], v[62:63], v[194:195]
  v_pk_mul_f32 v[200:201], v[62:63], v[200:201]
  v_pk_mul_f32 v[202:203], v[62:63], v[202:203]
  v_pk_mul_f32 v[208:209], v[62:63], v[208:209]
  v_pk_mul_f32 v[210:211], v[62:63], v[210:211]
  v_pk_mul_f32 v[216:217], v[62:63], v[216:217]
  v_pk_mul_f32 v[218:219], v[62:63], v[218:219]
  v_mov_b32 v62, v26
  v_mov_b32 v63, v26
  v_pk_mul_f32 v[196:197], v[62:63], v[196:197]
  v_pk_mul_f32 v[198:199], v[62:63], v[198:199]
  v_pk_mul_f32 v[204:205], v[62:63], v[204:205]
  v_pk_mul_f32 v[206:207], v[62:63], v[206:207]
  v_pk_mul_f32 v[212:213], v[62:63], v[212:213]
  v_pk_mul_f32 v[214:215], v[62:63], v[214:215]
  v_pk_mul_f32 v[220:221], v[62:63], v[220:221]
  v_pk_mul_f32 v[222:223], v[62:63], v[222:223]
  v_cmp_u_f32_e64 s[48:49], v192, v192
  v_add3_u32 v57, v192, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v193, v193
  v_add3_u32 v57, v193, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v192, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v194, v194
  v_add3_u32 v57, v194, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v195, v195
  v_add3_u32 v57, v195, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v193, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v196, v196
  v_add3_u32 v57, v196, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v197, v197
  v_add3_u32 v57, v197, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v194, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v198, v198
  v_add3_u32 v57, v198, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v199, v199
  v_add3_u32 v57, v199, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v195, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v200, v200
  v_add3_u32 v57, v200, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v201, v201
  v_add3_u32 v57, v201, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v196, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v202, v202
  v_add3_u32 v57, v202, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v203, v203
  v_add3_u32 v57, v203, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v197, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v204, v204
  v_add3_u32 v57, v204, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v205, v205
  v_add3_u32 v57, v205, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v198, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v206, v206
  v_add3_u32 v57, v206, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v207, v207
  v_add3_u32 v57, v207, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v199, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v208, v208
  v_add3_u32 v57, v208, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v209, v209
  v_add3_u32 v57, v209, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v200, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v210, v210
  v_add3_u32 v57, v210, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v211, v211
  v_add3_u32 v57, v211, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v201, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v212, v212
  v_add3_u32 v57, v212, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v213, v213
  v_add3_u32 v57, v213, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v202, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v214, v214
  v_add3_u32 v57, v214, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v215, v215
  v_add3_u32 v57, v215, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v203, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v216, v216
  v_add3_u32 v57, v216, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v217, v217
  v_add3_u32 v57, v217, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v204, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v218, v218
  v_add3_u32 v57, v218, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v219, v219
  v_add3_u32 v57, v219, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v205, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v220, v220
  v_add3_u32 v57, v220, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v221, v221
  v_add3_u32 v57, v221, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v206, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v222, v222
  v_add3_u32 v57, v222, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v223, v223
  v_add3_u32 v57, v223, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v207, v63, v62, s52
  s_cmp_ge_u32 s80, 0x200
  s_cselect_b32 s59, 0x200, s59
  s_mov_b64 exec, s[20:21]
  global_atomic_pk_add_bf16 v82, v66, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[20:21]
  global_atomic_pk_add_bf16 v82, v67, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[22:23]
  global_atomic_pk_add_bf16 v84, v68, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[22:23]
  global_atomic_pk_add_bf16 v84, v69, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[24:25]
  global_atomic_pk_add_bf16 v86, v70, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[24:25]
  global_atomic_pk_add_bf16 v86, v71, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[26:27]
  global_atomic_pk_add_bf16 v88, v72, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[26:27]
  global_atomic_pk_add_bf16 v88, v73, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[28:29]
  global_atomic_pk_add_bf16 v90, v74, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[28:29]
  global_atomic_pk_add_bf16 v90, v75, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[30:31]
  global_atomic_pk_add_bf16 v92, v76, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[30:31]
  global_atomic_pk_add_bf16 v92, v77, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[32:33]
  global_atomic_pk_add_bf16 v94, v78, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[32:33]
  global_atomic_pk_add_bf16 v94, v79, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[34:35]
  global_atomic_pk_add_bf16 v96, v80, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[34:35]
  global_atomic_pk_add_bf16 v96, v81, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_add_u32 s8, s8, s59
  s_addc_u32 s9, s9, 0x0
  s_addk_i32 s80, 256
  s_cmp_lt_i32 s80, s81
  s_cbranch_scc0 label_aligned_exit
  s_waitcnt vmcnt(32) & lgkmcnt(0)
  s_barrier
  v_mfma_f32_16x16x32_fp8_fp8 v[224:227], acc[80:81], v[146:147], 0x0
  buffer_load_dwordx4 acc[0:3], v53, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[224:227], acc[82:83], v[148:149], v[224:227]
  ds_read_b32 v66, v5 offset:38144
  ds_read_b32 v67, v5 offset:42496
  v_mfma_f32_16x16x32_fp8_fp8 v[228:231], acc[80:81], v[166:167], 0x0
  buffer_load_dword v23, v6, s[16:19], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[228:231], acc[82:83], v[168:169], v[228:231]
  ds_read_b32 v68, v5 offset:38176
  ds_read_b32 v69, v5 offset:42528
  v_mfma_f32_16x16x32_fp8_fp8 v[232:235], acc[84:85], v[146:147], 0x0
  buffer_load_dwordx4 acc[4:7], v54, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[232:235], acc[86:87], v[148:149], v[232:235]
  ds_read_b32 v70, v5 offset:38208
  ds_read_b32 v71, v5 offset:42560
  v_mfma_f32_16x16x32_fp8_fp8 v[236:239], acc[84:85], v[166:167], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[236:239], acc[86:87], v[168:169], v[236:239]
  ds_read_b32 v72, v5 offset:38240
  ds_read_b32 v73, v5 offset:42592
  v_mfma_f32_16x16x32_fp8_fp8 v[240:243], acc[88:89], v[146:147], 0x0
  buffer_load_dwordx4 acc[8:11], v55, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[240:243], acc[90:91], v[148:149], v[240:243]
  ds_read_b32 v74, v5 offset:46848
  ds_read_b32 v75, v5 offset:51200
  v_mfma_f32_16x16x32_fp8_fp8 v[244:247], acc[88:89], v[166:167], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[244:247], acc[90:91], v[168:169], v[244:247]
  ds_read_b32 v76, v5 offset:46880
  ds_read_b32 v77, v5 offset:51232
  v_mfma_f32_16x16x32_fp8_fp8 v[248:251], acc[92:93], v[146:147], 0x0
  buffer_load_dwordx4 acc[12:15], v56, s[12:15], 0x0 offen
  s_add_u32 s12, s12, s78
  s_addc_u32 s13, s13, 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[248:251], acc[94:95], v[148:149], v[248:251]
  ds_read_b32 v78, v5 offset:46912
  ds_read_b32 v79, v5 offset:51264
  v_mfma_f32_16x16x32_fp8_fp8 v[252:255], acc[92:93], v[166:167], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[252:255], acc[94:95], v[168:169], v[252:255]
  ds_read_b32 v80, v5 offset:46944
  ds_read_b32 v81, v5 offset:51296
  v_mul_f32_dpp v62, v24, v34 row_newbcast:0
  v_mov_b32 v63, v62
  v_pk_mul_f32 v[224:225], v[62:63], v[224:225]
  v_pk_mul_f32 v[226:227], v[62:63], v[226:227]
  v_pk_mul_f32 v[232:233], v[62:63], v[232:233]
  v_pk_mul_f32 v[234:235], v[62:63], v[234:235]
  v_mul_f32_dpp v62, v24, v34 row_newbcast:1
  v_mov_b32 v63, v62
  v_pk_mul_f32 v[240:241], v[62:63], v[240:241]
  v_pk_mul_f32 v[242:243], v[62:63], v[242:243]
  v_pk_mul_f32 v[248:249], v[62:63], v[248:249]
  v_pk_mul_f32 v[250:251], v[62:63], v[250:251]
  v_mul_f32_dpp v62, v24, v35 row_newbcast:0
  v_mov_b32 v63, v62
  v_pk_mul_f32 v[228:229], v[62:63], v[228:229]
  v_pk_mul_f32 v[230:231], v[62:63], v[230:231]
  v_pk_mul_f32 v[236:237], v[62:63], v[236:237]
  v_pk_mul_f32 v[238:239], v[62:63], v[238:239]
  v_mul_f32_dpp v62, v24, v35 row_newbcast:1
  v_mov_b32 v63, v62
  v_pk_mul_f32 v[244:245], v[62:63], v[244:245]
  v_pk_mul_f32 v[246:247], v[62:63], v[246:247]
  v_pk_mul_f32 v[252:253], v[62:63], v[252:253]
  v_pk_mul_f32 v[254:255], v[62:63], v[254:255]
  s_waitcnt vmcnt(33)
  v_mfma_f32_16x16x32_fp8_fp8 v[98:101], acc[96:97], v[150:151], 0x0
  buffer_load_dwordx4 acc[16:19], v53, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[98:101], acc[98:99], v[152:153], v[98:101]
  v_mfma_f32_16x16x32_fp8_fp8 v[102:105], acc[96:97], v[170:171], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[102:105], acc[98:99], v[172:173], v[102:105]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[100:101], v[150:151], 0x0
  buffer_load_dwordx4 acc[20:23], v54, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[102:103], v[152:153], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[100:101], v[170:171], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[102:103], v[172:173], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[104:105], v[150:151], 0x0
  buffer_load_dwordx4 acc[24:27], v55, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[106:107], v[152:153], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[104:105], v[170:171], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[106:107], v[172:173], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[108:109], v[150:151], 0x0
  buffer_load_dwordx4 acc[28:31], v56, s[12:15], 0x0 offen
  s_add_u32 s12, s12, s78
  s_addc_u32 s13, s13, 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[110:111], v[152:153], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[108:109], v[170:171], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[110:111], v[172:173], v[126:129]
  s_waitcnt vmcnt(33)
  v_mfma_f32_16x16x32_fp8_fp8 v[98:101], acc[112:113], v[154:155], v[98:101]
  buffer_load_dwordx4 acc[32:35], v53, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[98:101], acc[114:115], v[156:157], v[98:101]
  ds_write_b64 v4, v[192:193] offset:20736
  v_mfma_f32_16x16x32_fp8_fp8 v[102:105], acc[112:113], v[174:175], v[102:105]
  v_mfma_f32_16x16x32_fp8_fp8 v[102:105], acc[114:115], v[176:177], v[102:105]
  ds_write_b64 v4, v[194:195] offset:29440
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[116:117], v[154:155], v[106:109]
  buffer_load_dwordx4 acc[36:39], v54, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[118:119], v[156:157], v[106:109]
  ds_write_b64 v4, v[196:197] offset:22912
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[116:117], v[174:175], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[118:119], v[176:177], v[110:113]
  ds_write_b64 v4, v[198:199] offset:31616
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[120:121], v[154:155], v[114:117]
  buffer_load_dwordx4 acc[40:43], v55, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[122:123], v[156:157], v[114:117]
  ds_write_b64 v4, v[200:201] offset:25088
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[120:121], v[174:175], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[122:123], v[176:177], v[118:121]
  ds_write_b64 v4, v[202:203] offset:33792
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[124:125], v[154:155], v[122:125]
  buffer_load_dwordx4 acc[44:47], v56, s[12:15], 0x0 offen
  s_add_u32 s12, s12, s78
  s_addc_u32 s13, s13, 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[126:127], v[156:157], v[122:125]
  ds_write_b64 v4, v[204:205] offset:27264
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[124:125], v[174:175], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[126:127], v[176:177], v[126:129]
  ds_write_b64 v4, v[206:207] offset:35968
  v_mul_f32_dpp v62, v24, v36 row_newbcast:2
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[224:225], v[98:99], v[62:63], v[224:225]
  v_pk_fma_f32 v[226:227], v[100:101], v[62:63], v[226:227]
  v_pk_fma_f32 v[232:233], v[106:107], v[62:63], v[232:233]
  v_pk_fma_f32 v[234:235], v[108:109], v[62:63], v[234:235]
  v_mul_f32_dpp v62, v24, v36 row_newbcast:3
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[240:241], v[114:115], v[62:63], v[240:241]
  v_pk_fma_f32 v[242:243], v[116:117], v[62:63], v[242:243]
  v_pk_fma_f32 v[248:249], v[122:123], v[62:63], v[248:249]
  v_pk_fma_f32 v[250:251], v[124:125], v[62:63], v[250:251]
  v_mul_f32_dpp v62, v24, v37 row_newbcast:2
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[228:229], v[102:103], v[62:63], v[228:229]
  v_pk_fma_f32 v[230:231], v[104:105], v[62:63], v[230:231]
  v_pk_fma_f32 v[236:237], v[110:111], v[62:63], v[236:237]
  v_pk_fma_f32 v[238:239], v[112:113], v[62:63], v[238:239]
  v_mul_f32_dpp v62, v24, v37 row_newbcast:3
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[244:245], v[118:119], v[62:63], v[244:245]
  v_pk_fma_f32 v[246:247], v[120:121], v[62:63], v[246:247]
  v_pk_fma_f32 v[252:253], v[126:127], v[62:63], v[252:253]
  v_pk_fma_f32 v[254:255], v[128:129], v[62:63], v[254:255]
  s_waitcnt vmcnt(33)
  v_mfma_f32_16x16x32_fp8_fp8 v[98:101], acc[128:129], v[158:159], 0x0
  buffer_load_dwordx4 acc[48:51], v53, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[98:101], acc[130:131], v[160:161], v[98:101]
  v_mfma_f32_16x16x32_fp8_fp8 v[102:105], acc[128:129], v[178:179], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[102:105], acc[130:131], v[180:181], v[102:105]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[132:133], v[158:159], 0x0
  buffer_load_dwordx4 acc[52:55], v54, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[134:135], v[160:161], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[132:133], v[178:179], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[134:135], v[180:181], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[136:137], v[158:159], 0x0
  buffer_load_dwordx4 acc[56:59], v55, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[138:139], v[160:161], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[136:137], v[178:179], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[138:139], v[180:181], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[140:141], v[158:159], 0x0
  buffer_load_dwordx4 acc[60:63], v56, s[12:15], 0x0 offen
  s_add_u32 s12, s12, s78
  s_addc_u32 s13, s13, 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[142:143], v[160:161], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[140:141], v[178:179], 0x0
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[142:143], v[180:181], v[126:129]
  s_waitcnt vmcnt(33)
  v_mfma_f32_16x16x32_fp8_fp8 v[98:101], acc[144:145], v[162:163], v[98:101]
  buffer_load_dwordx4 acc[64:67], v53, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[98:101], acc[146:147], v[164:165], v[98:101]
  v_mfma_f32_16x16x32_fp8_fp8 v[102:105], acc[144:145], v[182:183], v[102:105]
  v_mfma_f32_16x16x32_fp8_fp8 v[102:105], acc[146:147], v[184:185], v[102:105]
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[148:149], v[162:163], v[106:109]
  buffer_load_dwordx4 acc[68:71], v54, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[106:109], acc[150:151], v[164:165], v[106:109]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[148:149], v[182:183], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[110:113], acc[150:151], v[184:185], v[110:113]
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[152:153], v[162:163], v[114:117]
  buffer_load_dwordx4 acc[72:75], v55, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[114:117], acc[154:155], v[164:165], v[114:117]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[152:153], v[182:183], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[118:121], acc[154:155], v[184:185], v[118:121]
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[156:157], v[162:163], v[122:125]
  buffer_load_dwordx4 acc[76:79], v56, s[12:15], 0x0 offen
  v_mfma_f32_16x16x32_fp8_fp8 v[122:125], acc[158:159], v[164:165], v[122:125]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[156:157], v[182:183], v[126:129]
  v_mfma_f32_16x16x32_fp8_fp8 v[126:129], acc[158:159], v[184:185], v[126:129]
  v_mul_f32_dpp v62, v24, v38 row_newbcast:4
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[224:225], v[98:99], v[62:63], v[224:225]
  v_pk_fma_f32 v[226:227], v[100:101], v[62:63], v[226:227]
  v_pk_fma_f32 v[232:233], v[106:107], v[62:63], v[232:233]
  v_pk_fma_f32 v[234:235], v[108:109], v[62:63], v[234:235]
  v_mul_f32_dpp v62, v24, v38 row_newbcast:5
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[240:241], v[114:115], v[62:63], v[240:241]
  v_pk_fma_f32 v[242:243], v[116:117], v[62:63], v[242:243]
  v_pk_fma_f32 v[248:249], v[122:123], v[62:63], v[248:249]
  v_pk_fma_f32 v[250:251], v[124:125], v[62:63], v[250:251]
  v_mul_f32_dpp v62, v24, v39 row_newbcast:4
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[228:229], v[102:103], v[62:63], v[228:229]
  v_pk_fma_f32 v[230:231], v[104:105], v[62:63], v[230:231]
  v_pk_fma_f32 v[236:237], v[110:111], v[62:63], v[236:237]
  v_pk_fma_f32 v[238:239], v[112:113], v[62:63], v[238:239]
  v_mul_f32_dpp v62, v24, v39 row_newbcast:5
  v_mov_b32 v63, v62
  v_pk_fma_f32 v[244:245], v[118:119], v[62:63], v[244:245]
  v_pk_fma_f32 v[246:247], v[120:121], v[62:63], v[246:247]
  v_pk_fma_f32 v[252:253], v[126:127], v[62:63], v[252:253]
  v_pk_fma_f32 v[254:255], v[128:129], v[62:63], v[254:255]
  s_add_u32 s60, 0x200, s80
  s_cmp_lt_u32 s60, s81
  s_cselect_b32 s56, s56, 0x0
  s_cselect_b32 s78, s78, 0x0
  s_cselect_b32 s79, s79, 0x0
  s_add_u32 s12, s12, s56
  s_addc_u32 s13, s13, 0x0
  s_add_u32 s16, s16, s79
  s_addc_u32 s17, s17, 0x0
  v_mov_b32 v62, v25
  v_mov_b32 v63, v25
  v_pk_mul_f32 v[224:225], v[62:63], v[224:225]
  v_pk_mul_f32 v[226:227], v[62:63], v[226:227]
  v_pk_mul_f32 v[232:233], v[62:63], v[232:233]
  v_pk_mul_f32 v[234:235], v[62:63], v[234:235]
  v_pk_mul_f32 v[240:241], v[62:63], v[240:241]
  v_pk_mul_f32 v[242:243], v[62:63], v[242:243]
  v_pk_mul_f32 v[248:249], v[62:63], v[248:249]
  v_pk_mul_f32 v[250:251], v[62:63], v[250:251]
  v_mov_b32 v62, v26
  v_mov_b32 v63, v26
  v_pk_mul_f32 v[228:229], v[62:63], v[228:229]
  v_pk_mul_f32 v[230:231], v[62:63], v[230:231]
  v_pk_mul_f32 v[236:237], v[62:63], v[236:237]
  v_pk_mul_f32 v[238:239], v[62:63], v[238:239]
  v_pk_mul_f32 v[244:245], v[62:63], v[244:245]
  v_pk_mul_f32 v[246:247], v[62:63], v[246:247]
  v_pk_mul_f32 v[252:253], v[62:63], v[252:253]
  v_pk_mul_f32 v[254:255], v[62:63], v[254:255]
  v_cmp_u_f32_e64 s[48:49], v224, v224
  v_add3_u32 v57, v224, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v225, v225
  v_add3_u32 v57, v225, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v224, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v226, v226
  v_add3_u32 v57, v226, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v227, v227
  v_add3_u32 v57, v227, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v225, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v228, v228
  v_add3_u32 v57, v228, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v229, v229
  v_add3_u32 v57, v229, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v226, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v230, v230
  v_add3_u32 v57, v230, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v231, v231
  v_add3_u32 v57, v231, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v227, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v232, v232
  v_add3_u32 v57, v232, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v233, v233
  v_add3_u32 v57, v233, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v228, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v234, v234
  v_add3_u32 v57, v234, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v235, v235
  v_add3_u32 v57, v235, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v229, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v236, v236
  v_add3_u32 v57, v236, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v237, v237
  v_add3_u32 v57, v237, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v230, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v238, v238
  v_add3_u32 v57, v238, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v239, v239
  v_add3_u32 v57, v239, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v231, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v240, v240
  v_add3_u32 v57, v240, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v241, v241
  v_add3_u32 v57, v241, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v232, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v242, v242
  v_add3_u32 v57, v242, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v243, v243
  v_add3_u32 v57, v243, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v233, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v244, v244
  v_add3_u32 v57, v244, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v245, v245
  v_add3_u32 v57, v245, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v234, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v246, v246
  v_add3_u32 v57, v246, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v247, v247
  v_add3_u32 v57, v247, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v235, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v248, v248
  v_add3_u32 v57, v248, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v249, v249
  v_add3_u32 v57, v249, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v236, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v250, v250
  v_add3_u32 v57, v250, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v251, v251
  v_add3_u32 v57, v251, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v237, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v252, v252
  v_add3_u32 v57, v252, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v253, v253
  v_add3_u32 v57, v253, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v238, v63, v62, s52
  v_cmp_u_f32_e64 s[48:49], v254, v254
  v_add3_u32 v57, v254, v60, 0x1
  v_cndmask_b32_e64 v62, v57, v59, s[48:49]
  v_cmp_u_f32_e64 s[48:49], v255, v255
  v_add3_u32 v57, v255, v60, 0x1
  v_cndmask_b32_e64 v63, v57, v59, s[48:49]
  v_perm_b32 v239, v63, v62, s52
  s_cmp_ge_u32 s80, 0x200
  s_cselect_b32 s59, 0x200, s59
  s_mov_b64 exec, s[20:21]
  global_atomic_pk_add_bf16 v82, v66, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[20:21]
  global_atomic_pk_add_bf16 v82, v67, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[22:23]
  global_atomic_pk_add_bf16 v84, v68, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[22:23]
  global_atomic_pk_add_bf16 v84, v69, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[24:25]
  global_atomic_pk_add_bf16 v86, v70, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[24:25]
  global_atomic_pk_add_bf16 v86, v71, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[26:27]
  global_atomic_pk_add_bf16 v88, v72, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[26:27]
  global_atomic_pk_add_bf16 v88, v73, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[28:29]
  global_atomic_pk_add_bf16 v90, v74, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[28:29]
  global_atomic_pk_add_bf16 v90, v75, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[30:31]
  global_atomic_pk_add_bf16 v92, v76, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[30:31]
  global_atomic_pk_add_bf16 v92, v77, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[32:33]
  global_atomic_pk_add_bf16 v94, v78, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[32:33]
  global_atomic_pk_add_bf16 v94, v79, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[34:35]
  global_atomic_pk_add_bf16 v96, v80, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[34:35]
  global_atomic_pk_add_bf16 v96, v81, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_add_u32 s8, s8, s59
  s_addc_u32 s9, s9, 0x0
  s_addk_i32 s80, 256
  s_cmp_lt_i32 s80, s81
  s_cbranch_scc0 label_aligned_exit
  s_branch label_gemm2_pi3
  label_main_loops_exit:
  s_cmp_ge_u32 s59, 0x0
  s_cselect_b32 s59, 0x200, s59
  s_waitcnt lgkmcnt(0)
  s_barrier
  s_cmp_eq_u32 s64, 0x100
  s_cbranch_scc0 label_nonedim256
  ds_write_b64 v4, v[192:193] offset:20736
  ds_write_b64 v4, v[194:195] offset:29440
  ds_write_b64 v4, v[196:197] offset:22912
  ds_write_b64 v4, v[198:199] offset:31616
  ds_write_b64 v4, v[200:201] offset:25088
  ds_write_b64 v4, v[202:203] offset:33792
  ds_write_b64 v4, v[204:205] offset:27264
  ds_write_b64 v4, v[206:207] offset:35968
  s_waitcnt lgkmcnt(0)
  s_barrier
  ds_read_b32 v66, v5 offset:20736
  ds_read_b32 v67, v5 offset:25088
  ds_read_b32 v68, v5 offset:20768
  ds_read_b32 v69, v5 offset:25120
  ds_read_b32 v70, v5 offset:20800
  ds_read_b32 v71, v5 offset:25152
  ds_read_b32 v72, v5 offset:20832
  ds_read_b32 v73, v5 offset:25184
  ds_read_b32 v74, v5 offset:29440
  ds_read_b32 v75, v5 offset:33792
  ds_read_b32 v76, v5 offset:29472
  ds_read_b32 v77, v5 offset:33824
  ds_read_b32 v78, v5 offset:29504
  ds_read_b32 v79, v5 offset:33856
  ds_read_b32 v80, v5 offset:29536
  ds_read_b32 v81, v5 offset:33888
  s_waitcnt lgkmcnt(0)
  s_mov_b64 exec, s[20:21]
  global_atomic_pk_add_bf16 v82, v66, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[20:21]
  global_atomic_pk_add_bf16 v82, v67, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[22:23]
  global_atomic_pk_add_bf16 v84, v68, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[22:23]
  global_atomic_pk_add_bf16 v84, v69, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[24:25]
  global_atomic_pk_add_bf16 v86, v70, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[24:25]
  global_atomic_pk_add_bf16 v86, v71, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[26:27]
  global_atomic_pk_add_bf16 v88, v72, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[26:27]
  global_atomic_pk_add_bf16 v88, v73, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[28:29]
  global_atomic_pk_add_bf16 v90, v74, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[28:29]
  global_atomic_pk_add_bf16 v90, v75, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[30:31]
  global_atomic_pk_add_bf16 v92, v76, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[30:31]
  global_atomic_pk_add_bf16 v92, v77, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[32:33]
  global_atomic_pk_add_bf16 v94, v78, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[32:33]
  global_atomic_pk_add_bf16 v94, v79, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[34:35]
  global_atomic_pk_add_bf16 v96, v80, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[34:35]
  global_atomic_pk_add_bf16 v96, v81, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_branch code_exit
  label_nonedim256:
  ds_read_b32 v66, v5 offset:20736
  ds_read_b32 v67, v5 offset:25088
  ds_read_b32 v68, v5 offset:20768
  ds_read_b32 v69, v5 offset:25120
  ds_read_b32 v70, v5 offset:20800
  ds_read_b32 v71, v5 offset:25152
  ds_read_b32 v72, v5 offset:20832
  ds_read_b32 v73, v5 offset:25184
  ds_read_b32 v74, v5 offset:29440
  ds_read_b32 v75, v5 offset:33792
  ds_read_b32 v76, v5 offset:29472
  ds_read_b32 v77, v5 offset:33824
  ds_read_b32 v78, v5 offset:29504
  ds_read_b32 v79, v5 offset:33856
  ds_read_b32 v80, v5 offset:29536
  ds_read_b32 v81, v5 offset:33888
  s_waitcnt lgkmcnt(0)
  s_mov_b64 exec, s[20:21]
  global_atomic_pk_add_bf16 v82, v66, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[20:21]
  global_atomic_pk_add_bf16 v82, v67, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[22:23]
  global_atomic_pk_add_bf16 v84, v68, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[22:23]
  global_atomic_pk_add_bf16 v84, v69, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[24:25]
  global_atomic_pk_add_bf16 v86, v70, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[24:25]
  global_atomic_pk_add_bf16 v86, v71, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[26:27]
  global_atomic_pk_add_bf16 v88, v72, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[26:27]
  global_atomic_pk_add_bf16 v88, v73, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[28:29]
  global_atomic_pk_add_bf16 v90, v74, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[28:29]
  global_atomic_pk_add_bf16 v90, v75, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[30:31]
  global_atomic_pk_add_bf16 v92, v76, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[30:31]
  global_atomic_pk_add_bf16 v92, v77, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[32:33]
  global_atomic_pk_add_bf16 v94, v78, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[32:33]
  global_atomic_pk_add_bf16 v94, v79, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[34:35]
  global_atomic_pk_add_bf16 v96, v80, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[34:35]
  global_atomic_pk_add_bf16 v96, v81, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_add_u32 s8, s8, s59
  s_addc_u32 s9, s9, 0x0
  ds_write_b64 v4, v[224:225] offset:38144
  ds_write_b64 v4, v[226:227] offset:46848
  ds_write_b64 v4, v[228:229] offset:40320
  ds_write_b64 v4, v[230:231] offset:49024
  ds_write_b64 v4, v[232:233] offset:42496
  ds_write_b64 v4, v[234:235] offset:51200
  ds_write_b64 v4, v[236:237] offset:44672
  ds_write_b64 v4, v[238:239] offset:53376
  s_waitcnt lgkmcnt(0)
  s_barrier
  ds_read_b32 v66, v5 offset:38144
  ds_read_b32 v67, v5 offset:42496
  ds_read_b32 v68, v5 offset:38176
  ds_read_b32 v69, v5 offset:42528
  ds_read_b32 v70, v5 offset:38208
  ds_read_b32 v71, v5 offset:42560
  ds_read_b32 v72, v5 offset:38240
  ds_read_b32 v73, v5 offset:42592
  ds_read_b32 v74, v5 offset:46848
  ds_read_b32 v75, v5 offset:51200
  ds_read_b32 v76, v5 offset:46880
  ds_read_b32 v77, v5 offset:51232
  ds_read_b32 v78, v5 offset:46912
  ds_read_b32 v79, v5 offset:51264
  ds_read_b32 v80, v5 offset:46944
  ds_read_b32 v81, v5 offset:51296
  s_waitcnt lgkmcnt(0)
  s_mov_b64 exec, s[20:21]
  global_atomic_pk_add_bf16 v82, v66, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[20:21]
  global_atomic_pk_add_bf16 v82, v67, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[22:23]
  global_atomic_pk_add_bf16 v84, v68, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[22:23]
  global_atomic_pk_add_bf16 v84, v69, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[24:25]
  global_atomic_pk_add_bf16 v86, v70, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[24:25]
  global_atomic_pk_add_bf16 v86, v71, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[26:27]
  global_atomic_pk_add_bf16 v88, v72, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[26:27]
  global_atomic_pk_add_bf16 v88, v73, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[28:29]
  global_atomic_pk_add_bf16 v90, v74, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[28:29]
  global_atomic_pk_add_bf16 v90, v75, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[30:31]
  global_atomic_pk_add_bf16 v92, v76, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[30:31]
  global_atomic_pk_add_bf16 v92, v77, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[32:33]
  global_atomic_pk_add_bf16 v94, v78, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[32:33]
  global_atomic_pk_add_bf16 v94, v79, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[34:35]
  global_atomic_pk_add_bf16 v96, v80, s[8:9]
  s_mov_b64 exec, s[36:37]
  s_mov_b64 exec, s[34:35]
  global_atomic_pk_add_bf16 v96, v81, s[8:9] offset:256
  s_mov_b64 exec, s[36:37]
  code_exit:
  s_waitcnt vmcnt(0) & expcnt(0) & lgkmcnt(0)
  s_endpgm
.rodata
.p2align 6
.amdhsa_kernel _ZN5aiter53fmoe_bf16_blockscaleFp8_g1u1_novs_silu_1tg_32x320_64aE
  .amdhsa_next_free_sgpr 96
  .amdhsa_next_free_vgpr 416
  .amdhsa_accum_offset 256
  .amdhsa_group_segment_fixed_size 65536
  .amdhsa_user_sgpr_kernarg_segment_ptr 1
  .amdhsa_system_sgpr_workgroup_id_x 1
  .amdhsa_system_sgpr_workgroup_id_y 1
  .amdhsa_system_sgpr_workgroup_id_z 1
  .amdhsa_system_vgpr_workitem_id 0
.end_amdhsa_kernel
.rodata
.p2align 6
.amdgpu_metadata
amdhsa.version:
- 1
- 0
amdhsa.kernels:
- .name: '_ZN5aiter53fmoe_bf16_blockscaleFp8_g1u1_novs_silu_1tg_32x320_64aE'
  .symbol: _ZN5aiter53fmoe_bf16_blockscaleFp8_g1u1_novs_silu_1tg_32x320_64aE.kd
  .kernarg_segment_size: 400
  .group_segment_fixed_size: 65536
  .private_segment_fixed_size: 0
  .kernarg_segment_align: 4
  .wavefront_size: 64
  .sgpr_count: 96
  .vgpr_count: 256
  .agpr_count: 160
  .max_flat_workgroup_size: 256
  .args:
  - .name: 'R'
    .size: 8
    .value_kind: global_buffer
    .offset: 0
    .address_space: global
    .is_const: false
  - .name: 'R_pad0'
    .size: 8
    .value_kind: by_value
    .offset: 8
  - .name: 'X'
    .size: 8
    .value_kind: global_buffer
    .offset: 16
    .address_space: global
    .is_const: true
  - .name: 'X_pad0'
    .size: 8
    .value_kind: by_value
    .offset: 24
  - .name: 'G'
    .size: 8
    .value_kind: global_buffer
    .offset: 32
    .address_space: global
    .is_const: true
  - .name: 'G_pad0'
    .size: 8
    .value_kind: by_value
    .offset: 40
  - .name: 'Xc'
    .size: 8
    .value_kind: global_buffer
    .offset: 48
    .address_space: global
    .is_const: true
  - .name: 'Xc_pad0'
    .size: 8
    .value_kind: by_value
    .offset: 56
  - .name: 'D'
    .size: 8
    .value_kind: global_buffer
    .offset: 64
    .address_space: global
    .is_const: true
  - .name: 'D_pad0'
    .size: 8
    .value_kind: by_value
    .offset: 72
  - .name: 'XQ'
    .size: 8
    .value_kind: global_buffer
    .offset: 80
    .address_space: global
    .is_const: true
  - .name: 'XQ_pad0'
    .size: 8
    .value_kind: by_value
    .offset: 88
  - .name: 'GQ'
    .size: 8
    .value_kind: global_buffer
    .offset: 96
    .address_space: global
    .is_const: true
  - .name: 'GQ_pad0'
    .size: 8
    .value_kind: by_value
    .offset: 104
  - .name: 'DQ'
    .size: 8
    .value_kind: global_buffer
    .offset: 112
    .address_space: global
    .is_const: true
  - .name: 'DQ_pad0'
    .size: 8
    .value_kind: by_value
    .offset: 120
  - .name: 'GsmQ'
    .size: 8
    .value_kind: global_buffer
    .offset: 128
    .address_space: global
    .is_const: true
  - .name: 'GsmQ_pad0'
    .size: 8
    .value_kind: by_value
    .offset: 136
  - .name: 'STP'
    .size: 8
    .value_kind: global_buffer
    .offset: 144
    .address_space: global
    .is_const: true
  - .name: 'STP_pad0'
    .size: 8
    .value_kind: by_value
    .offset: 152
  - .name: 'SW'
    .size: 8
    .value_kind: global_buffer
    .offset: 160
    .address_space: global
    .is_const: true
  - .name: 'SW_pad0'
    .size: 8
    .value_kind: by_value
    .offset: 168
  - .name: 'SEP'
    .size: 8
    .value_kind: global_buffer
    .offset: 176
    .address_space: global
    .is_const: true
  - .name: 'SEP_pad0'
    .size: 8
    .value_kind: by_value
    .offset: 184
  - .name: 'dim_len'
    .size: 4
    .value_kind: by_value
    .offset: 192
  - .name: 'dim_len_pad0'
    .size: 4
    .value_kind: by_value
    .offset: 196
  - .name: 'dim_len_pad1'
    .size: 4
    .value_kind: by_value
    .offset: 200
  - .name: 'dim_len_pad2'
    .size: 4
    .value_kind: by_value
    .offset: 204
  - .name: 'hidden_dim'
    .size: 4
    .value_kind: by_value
    .offset: 208
  - .name: 'hidden_dim_pad0'
    .size: 4
    .value_kind: by_value
    .offset: 212
  - .name: 'hidden_dim_pad1'
    .size: 4
    .value_kind: by_value
    .offset: 216
  - .name: 'hidden_dim_pad2'
    .size: 4
    .value_kind: by_value
    .offset: 220
  - .name: 'token_cnt'
    .size: 4
    .value_kind: by_value
    .offset: 224
  - .name: 'token_cnt_pad0'
    .size: 4
    .value_kind: by_value
    .offset: 228
  - .name: 'token_cnt_pad1'
    .size: 4
    .value_kind: by_value
    .offset: 232
  - .name: 'token_cnt_pad2'
    .size: 4
    .value_kind: by_value
    .offset: 236
  - .name: 'expert_cnt'
    .size: 4
    .value_kind: by_value
    .offset: 240
  - .name: 'expert_cnt_pad0'
    .size: 4
    .value_kind: by_value
    .offset: 244
  - .name: 'expert_cnt_pad1'
    .size: 4
    .value_kind: by_value
    .offset: 248
  - .name: 'expert_cnt_pad2'
    .size: 4
    .value_kind: by_value
    .offset: 252
  - .name: 'X_stride'
    .size: 4
    .value_kind: by_value
    .offset: 256
  - .name: 'X_stride_pad0'
    .size: 4
    .value_kind: by_value
    .offset: 260
  - .name: 'X_stride_pad1'
    .size: 4
    .value_kind: by_value
    .offset: 264
  - .name: 'X_stride_pad2'
    .size: 4
    .value_kind: by_value
    .offset: 268
  - .name: 'GU_stride'
    .size: 4
    .value_kind: by_value
    .offset: 272
  - .name: 'GU_stride_pad0'
    .size: 4
    .value_kind: by_value
    .offset: 276
  - .name: 'GU_stride_pad1'
    .size: 4
    .value_kind: by_value
    .offset: 280
  - .name: 'GU_stride_pad2'
    .size: 4
    .value_kind: by_value
    .offset: 284
  - .name: 'D_stride'
    .size: 4
    .value_kind: by_value
    .offset: 288
  - .name: 'D_stride_pad0'
    .size: 4
    .value_kind: by_value
    .offset: 292
  - .name: 'D_stride_pad1'
    .size: 4
    .value_kind: by_value
    .offset: 296
  - .name: 'D_stride_pad2'
    .size: 4
    .value_kind: by_value
    .offset: 300
  - .name: 'R_stride'
    .size: 4
    .value_kind: by_value
    .offset: 304
  - .name: 'R_stride_pad0'
    .size: 4
    .value_kind: by_value
    .offset: 308
  - .name: 'R_stride_pad1'
    .size: 4
    .value_kind: by_value
    .offset: 312
  - .name: 'R_stride_pad2'
    .size: 4
    .value_kind: by_value
    .offset: 316
  - .name: 'expert_GU_stride'
    .size: 4
    .value_kind: by_value
    .offset: 320
  - .name: 'expert_GU_stride_pad0'
    .size: 4
    .value_kind: by_value
    .offset: 324
  - .name: 'expert_GU_stride_pad1'
    .size: 4
    .value_kind: by_value
    .offset: 328
  - .name: 'expert_GU_stride_pad2'
    .size: 4
    .value_kind: by_value
    .offset: 332
  - .name: 'expert_D_stride'
    .size: 4
    .value_kind: by_value
    .offset: 336
  - .name: 'expert_D_stride_pad0'
    .size: 4
    .value_kind: by_value
    .offset: 340
  - .name: 'expert_D_stride_pad1'
    .size: 4
    .value_kind: by_value
    .offset: 344
  - .name: 'expert_D_stride_pad2'
    .size: 4
    .value_kind: by_value
    .offset: 348
  - .name: 'expert_GU_quant_stride'
    .size: 4
    .value_kind: by_value
    .offset: 352
  - .name: 'expert_GU_quant_stride_pad0'
    .size: 4
    .value_kind: by_value
    .offset: 356
  - .name: 'expert_GU_quant_stride_pad1'
    .size: 4
    .value_kind: by_value
    .offset: 360
  - .name: 'expert_GU_quant_stride_pad2'
    .size: 4
    .value_kind: by_value
    .offset: 364
  - .name: 'expert_D_quant_stride'
    .size: 4
    .value_kind: by_value
    .offset: 368
  - .name: 'expert_D_quant_stride_pad0'
    .size: 4
    .value_kind: by_value
    .offset: 372
  - .name: 'expert_D_quant_stride_pad1'
    .size: 4
    .value_kind: by_value
    .offset: 376
  - .name: 'expert_D_quant_stride_pad2'
    .size: 4
    .value_kind: by_value
    .offset: 380
  - .name: 'expert_smooth_quant_stride'
    .size: 4
    .value_kind: by_value
    .offset: 384
  - .name: 'expert_smooth_quant_stride_pad0'
    .size: 4
    .value_kind: by_value
    .offset: 388
  - .name: 'expert_smooth_quant_stride_pad1'
    .size: 4
    .value_kind: by_value
    .offset: 392
  - .name: 'expert_smooth_quant_stride_pad2'
    .size: 4
    .value_kind: by_value
    .offset: 396
.end_amdgpu_metadata
