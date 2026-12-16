# CDNA3 / CDNA4 中文阅读入口

本文是非官方中文阅读导引，不是 AMD 发布的架构规范。下面的四份中文译本与仓库中的英文 Markdown 一一对应；英文 Markdown 本身也是 PDF 的非官方转换版本，可能存在缺字、表格错位或图片缺失。遇到歧义，尤其是指令依赖、等待周期、数值格式和编码限制，请以各文档开头链接的 AMD 原始 PDF 为准。

## 从哪里开始

| 架构 | 先看全貌：架构白皮书 | 写 kernel 时查：ISA 参考手册 |
| --- | --- | --- |
| CDNA3 | [中文白皮书](machine_readable_spec/cdna3/whitepaper.zh-CN.md) · [英文原文](machine_readable_spec/cdna3/whitepaper.md) | [中文 ISA 手册](machine_readable_spec/cdna3/README.zh-CN.md) · [英文原文](machine_readable_spec/cdna3/README.md) |
| CDNA4 | [中文白皮书](machine_readable_spec/cdna4/whitepaper.zh-CN.md) · [英文原文](machine_readable_spec/cdna4/whitepaper.md) | [中文 ISA 手册](machine_readable_spec/cdna4/README.zh-CN.md) · [英文原文](machine_readable_spec/cdna4/README.md) |

白皮书解释芯片为什么这样设计，重点是 chiplet、Compute Unit、矩阵计算、存储层次和系统互连。ISA 手册解释程序能看到的状态以及每条指令的行为，后半部分是大量指令和编码表；初读不必从第一页一直读到最后一页。

译文保留 `wavefront`、`workgroup`、`lane`、SGPR、VGPR、LDS、MFMA 等常见术语，以及指令名、寄存器字段、代码、公式、数值和链接目标，方便对照英文资料与汇编代码。代码块及其中的注释保留原样。原文已缺失的信息不会在译文中猜测补齐。

## 先建立这几个概念

- **XCD / IOD**：XCD 放计算单元和较低层级 cache，IOD 承载共享存储、HBM 控制器与互连等基础设施。它们通过 Infinity Fabric 组成一个逻辑处理器。不要把一个 XCD 当作整个 GPU。
- **Compute Unit（CU）**：执行 kernel 的计算资源，包含标量、向量、矩阵运算以及访存相关单元。单个 CU 的能力和整个 GPU 的总吞吐量是两个不同层次的问题。
- **workgroup / wavefront / lane**：一个 workgroup 由一个或多个 wavefront 组成；这两代 CDNA 的一个 wavefront 包含 64 个 work-item。`lane` 表示 wavefront 内的一个执行位置。workgroup 内可以通过 LDS 共享数据并进行同步。
- **SALU / SGPR 与 VALU / VGPR**：标量路径操作每个 wavefront 共用的值；向量路径操作每个 lane 各自的值。一个 VGPR 编号对应的是各 lane 的一组值，而不是整个 wavefront 共享的一个标量。
- **EXEC / VCC / SCC**：EXEC 控制向量、向量访存和 LDS 指令中哪些 lane 生效；VCC 通常保存逐 lane 的比较结果；SCC 是标量条件码。EXEC 不会屏蔽标量执行或分支。
- **LDS / cache / HBM / scratch**：LDS 是软件显式寻址的片上共享存储，不是自动管理的 cache；HBM 是设备的大容量内存。scratch 是私有存储的地址空间，不要因为“私有”就把它当作片上寄存器。
- **MFMA / AccVGPR**：MFMA 在 Matrix Core 上执行矩阵乘加；参与运算的矩阵元素分布在多个 lane 和寄存器中。阅读 MFMA 时，要同时看矩阵形状、输入/输出数据格式、lane 布局和依赖规则，而不只是指令名字。

这些概念的规范定义见两份 ISA 手册的第 1～3 章；以下阅读路线直接链接到相应章节。

## CDNA3 到 CDNA4：先关注哪些变化

下表来自仓库中两代架构的白皮书及 ISA 手册。芯片规模、HBM 容量与带宽按表中明确列出的产品比较；不是同代所有型号的统一规格。`KB`、`MB` 等单位沿用原始文档。

| 项目 | CDNA3：MI300X | CDNA4：MI355X / MI350 系列所述设计 |
| --- | --- | --- |
| chiplet 组织 | 8 个 XCD、4 个 IOD | 8 个 XCD、2 个 IOD |
| XCD 工艺 | TSMC N5 | TSMC N3P |
| 启用的 CU 数 | 每 XCD 38 个，合计 304 个 | 每 XCD 32 个，合计 256 个 |
| 每 CU 的 LDS | 64 KB，32 banks | 160 KB，64 banks |
| LDS 分配粒度与对齐（ISA §3.6.5） | 512 bytes | 1280 bytes |
| 每 CU 的 L1 向量数据 cache | 32 KB | 32 KB |
| 每 XCD 的 L2 cache | 4 MB | 4 MB |
| 共享 Infinity Cache | 256 MB | 256 MB |
| 低精度矩阵计算重点 | FP16、BF16、FP8、INT8，以及稀疏矩阵支持 | 增强低精度吞吐量，增加 MXFP8、MXFP6、MXFP4 等 micro-scaling 支持 |
| 单 GPU 的 HBM | MI300X：192 GB HBM3 | MI350 系列：288 GB HBM3E |
| HBM 峰值理论带宽 | MI300X：5.3 TB/s | MI350 系列：8 TB/s |

**不要只按 CU 数判断快慢，也不要把所有数据类型的吞吐量都按同一倍率换算。** CDNA4 的重点包含更强的低精度矩阵计算、更大的 LDS 和存储/互连改进；白皮书的 FP64、FP32、FP16、FP8、MXFP4 等项目变化不同。实际 kernel 还受访存、寄存器占用、LDS、指令依赖和数据布局限制。

## 推荐阅读路线

### 1. 执行模型与程序状态

先读第 2 章，理解 workgroup、64-lane wavefront 和标量/向量执行；再读第 3 章，认识程序能访问的状态。

- 程序组织：[CDNA3](machine_readable_spec/cdna3/README.zh-CN.md#page-12-0) · [CDNA4](machine_readable_spec/cdna4/README.zh-CN.md#page-12-0)
- kernel 状态总览：[CDNA3](machine_readable_spec/cdna3/README.zh-CN.md#page-15-1) · [CDNA4](machine_readable_spec/cdna4/README.zh-CN.md#page-15-1)
- EXEC mask：[CDNA3](machine_readable_spec/cdna3/README.zh-CN.md#page-16-1) · [CDNA4](machine_readable_spec/cdna4/README.zh-CN.md#page-16-1)
- GPR 与 LDS 分配、对齐及越界行为：[CDNA3](machine_readable_spec/cdna3/README.zh-CN.md#page-18-0) · [CDNA4](machine_readable_spec/cdna4/README.zh-CN.md#page-18-0)

### 2. 先弄清等待和同步，再开始安排流水

第 4 章区分数据依赖等待和需要手工插入的等待周期。`s_waitcnt`、`s_barrier`、`s_nop` 不是相互替代的机制：等待特定未完成操作、workgroup 内同步和满足特定指令间隔约束，是不同的问题。

- 数据依赖与 `s_waitcnt`：[CDNA3 §4.4](machine_readable_spec/cdna3/README.zh-CN.md#page-26-1) · [CDNA4 §4.4](machine_readable_spec/cdna4/README.zh-CN.md#page-26-1)
- 手工等待周期与 NOP：[CDNA3 §4.5](machine_readable_spec/cdna3/README.zh-CN.md#page-27-0) · [CDNA4 §4.5](machine_readable_spec/cdna4/README.zh-CN.md#page-27-0)

不能把相邻两条 Python 指令调用理解为上一条异步访存已经完成。SuperAssembler 只生成你写出的指令，不会自动插入上述等待或屏障；具体规则还要继续查目标架构的访存章节及 MFMA 依赖表。

### 3. 按数据路径阅读访存章节

两代手册的第 8～11 章分别覆盖标量访存、向量 buffer 访存、FLAT/GLOBAL/SCRATCH 和 Data Share。读一个实际 kernel 时，先标出每条 load/store 的地址来自哪里、数据落在哪类寄存器、需要哪个等待计数器，以及何时可以消费或覆盖结果。

不要把“数据已经到达”“另一个 wavefront 已经执行到同一点”和“写入对其他执行者可见”混为一谈。对于跨 wave 的 LDS 共享，必须同时考虑生产者/消费者的数据依赖与 workgroup 同步。

### 4. 最后深入 MFMA 和低精度格式

- MFMA 语义、示例和布局：[CDNA3 §7.1](machine_readable_spec/cdna3/README.zh-CN.md#page-47-1) · [CDNA4 §7.1](machine_readable_spec/cdna4/README.zh-CN.md#page-48-1)
- CDNA4 的 Block Scaled Matrices：[§7.2](machine_readable_spec/cdna4/README.zh-CN.md#page-62-0)

MFMA 的输入不是一个连续存放的完整 Python 矩阵，而是按指定布局分布在各 lane 的寄存器值。CDNA4 的 block scaling 还引入块级 scale/exponent 信息。移植 kernel 时，不能只把目标架构名从 CDNA3 改成 CDNA4；还应核对 opcode、输入格式、寄存器与 lane 布局、LDS 组织和等待规则。

## 如何对照 SuperAssembler 代码

- 回到[项目 README](../README.md)，看 `@kernel`、`CDNA3(func)` / `CDNA4(func)` 和指令发射接口。
- `superasm/gen/` 是生成的架构指令与寄存器接口；`superasm/std/` 提供寄存器、LDS 分配及指令宏。
- [CDNA3 samples](../samples/cdna3/) 与 [CDNA4 samples](../samples/cdna4/) 可用于对照“指令做什么”和“Python 如何生成它”。
- 本分支额外包含 [CDNA3 MHA](../samples/cdna3/mha/README.md)、[CDNA4 FMHA hd256](../samples/cdna4/fmha_hd256/README.md) 和 [CDNA4 FMoE](../samples/cdna4/fmoe/README.md) 的说明。这些是具体 kernel 实例，不是通用架构规范。

中文手册保留原文的 `page-*` 锚点，因此目录和本页的章节链接仍能直接定位。指令助记符通常保持英文，可以用原始名字搜索。
