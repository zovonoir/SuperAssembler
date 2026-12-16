> **仓库声明（非 AMD 出版物内容）。** 本文是 [AMD 源 PDF](https://www.amd.com/content/dam/amd/en/documents/instinct-tech-docs/white-papers/amd-cdna-3-white-paper.pdf) 的非官方 Markdown 转换版本，由自动化工具生成，以便浏览和文本搜索。本文与 AMD 无关联，也未获 AMD 认可，并且可能存在错误和遗漏。AMD 保留对原始出版物的权利；下方转载了源文档中的 AMD 版权和商标声明。请以链接中的 PDF 为权威版本。

[English](whitepaper.md) | [简体中文](whitepaper.zh-CN.md) | [中文阅读入口](../../README.zh-CN.md)

> **译文说明（非 AMD 官方翻译）：** 本文是同目录英文 Markdown 的简体中文译本，保留指令名、寄存器字段、代码块及其注释、公式、数值、图片和链接目标。英文 Markdown 本身为 PDF 的非官方转换，可能存在转换错误或缺失；译文不补猜原文缺失内容。有歧义时，请查阅本页所链接的 AMD 原始 PDF。

# AMD CDNA 3 架构

# **引言**

过去三十年来，GPU 彻底改变了从智能手机、PC 到数据中心的整个计算生态系统。当今一些由机器学习赋能、最令人振奋的应用，如果没有 GPU 加速便无法实现。在此期间，原本不起眼的显卡已从固定功能的卸载引擎转变为通用处理器，可加速 Python、C++ 和 Fortran 等编程语言，而且其演进仍在继续。

过去十年中，AMD 一直引领系统架构的演进，以前所未有的规模统一 CPU 和 GPU 计算。首个百亿亿次级系统的核心 AMD Instinct™ MI250X 得益于 AMD CDNA™ 2 架构和先进封装，以及 AMD Infinity Fabric™；后者以缓存一致性的方式连接 Instinct GPU 与 AMD EPYC™ 7453s CPU。

AMD Instinct MI200 加速器系列迈出了采用先进封装的最初几步，使用两个相同的裸片，每个裸片都集成计算、内存和通信这三个基本要素。AMD CDNA 2 实现了全面改进，尤其着重于改进通信接口，以扩展至最大规模的系统。

AMD 加速计算战略采用先进封装来实现异构集成，而 AMD CDNA™ 3 架构继续引领这一演进。这一战略带来卓越性能，通过一种将 CPU 与 GPU 紧密耦合的一致性编程模型改变计算范式，以解决我们这个时代最具挑战性的问题。AMD CDNA™ 3 架构取得了重大进展，并在最新的 AMD Instinct MI300 系列产品中提供迄今最高的性能、效率和可编程性。

如图 1 所示，该架构利用 3D 封装技术的最新进展，在异构封装内从根本上重新划分了处理器的计算、内存和通信要素。Instinct MI300 系列产品最多集成 8 个垂直堆叠的加速器复合裸片（XCD）以及 4 个包含系统基础设施的 I/O 裸片（IOD），它们全部通过 AMD Infinity Fabric™ 技术互连，并连接至 8 个高带宽内存（HBM）堆栈。在最底层，GPU 核心内向量和矩阵数据的计算吞吐量得到增强，并通过对稀疏数据的原生支持进一步提升。在宏观层面，对物理实现的这种彻底重新思考，与完全重新设计的缓存和内存层次结构相结合；该层次结构可随计算能力提升而平滑扩展，并将缓存一致性作为首要设计要素加以集成。

图 1. 先进 3D 封装与 AMD Instinct™ MI300 系列处理器基于 chiplet 的构造

这种设计提供了构建 AMD CDNA 3 不同变体的灵活性，例如 Instinct MI300X 和 MI325X 独立 GPU，或 Instinct MI300A APU，如下方图 2 所示。Instinct MI300X 独立 GPU 主要侧重于加速器计算，并集成 8 个加速器复合裸片（XCD）。对于机器学习中常见的低精度数据，Instinct MI300X 和 MI325X 独立 GPU 提供了显著的代际性能提升，峰值吞吐量为 3.4-6.8X，理论 FP8 峰值性能达到 2.6 PFLOP/s。MI300-11 对于使用单精度和双精度的传统 HPC 工作负载，计算吞吐量提高了 1.7-3.4X，单个处理器提供 163.4 TFLOP/S 的 FP64 矩阵性能。MI300-11、MI325X-019

相比之下，Instinct MI300A APU 在一个封装中完整集成 CPU、GPU 和内存。它将 Instinct MI300X GPU 的加速器计算能力减少 25%，为三个基于“Zen 4”x86 的 CPU 裸片腾出空间，这些 CPU 裸片与 6 个 GPU 裸片紧密耦合。该 APU 以极低延迟共享同一个虚拟和物理内存池。Instinct MI300A APU 是全球首款高性能数据中心 APU，通过消除主机/设备之间的数据复制，极大地提升了开发者的易用性；同时，通过去除 DIMM 和 CPU 到 GPU 通信链路等组件，帮助系统大幅节省功耗和面积。

![](whitepaper-assets/_page_2_Picture_2.jpeg)

图 2. AMD Instinct™ MI300A APU、MI300X 和 MI325X 独立 GPU 的框图

AMD CDNA 2 架构利用先进封装，将同构裸片耦合到一个双处理器封装中，通过在中介桥上形成的单条高带宽、低延迟互连，连接两个加速器裸片。这种简单的方法通过复制计算、内存和通信资源，并使用超出单个裸片可实现规模的硅片资源，实现了资源翻倍。相比之下，AMD CDNA 3 坚定地拥抱 chiplet 的未来。它是一个由十二个 chiplet 组成的单一逻辑处理器，每个 chiplet 的设计和制造均针对计算，或内存与通信进行了专门优化，所有 chiplet 都通过 AMD Infinity Fabric 片上网络互连。

# **CHIPLET 架构的重新划分**

![](whitepaper-assets/_page_3_Diagram_2.jpeg)

第一组 chiplet 是加速器复合裸片（XCD），它们包含处理器的计算要素以及缓存层次结构中的最低层，并采用台积电的 5nm 工艺制造。

# **AMD CDNA 3 计算**

图 3. 加速器复合裸片（XCD）的概念框图

如上方图 3 所示，每个 XCD 都包含一组共享的全局资源，例如调度器、硬件队列，以及四个异步计算引擎（ACE）。这些 ACE 将计算着色器 workgroup 发送到 Compute Unit（CU），后者是 AMD CDNA™ 3 架构的计算核心。四个 ACE 各自关联 40 个 CU，但总计只有 38 个 CU 处于启用状态，另有 2 个被禁用以进行良率管理。这 38 个 CU 共享一个 4MB L2 缓存，用于合并该裸片的全部内存流量。AMD CDNA 3 XCD 裸片是比 AMD Instinct™ MI200 系列 GPU 计算裸片更小的构建模块，其 CU 数量不到后者的一半，但通过采用更先进的封装，处理器包含 6-8 个 XCD，总计最多 304 个 CU，数量大约多 40%（相较于 Instinct MI250X GPU）。MI300-15

# **AMD CDNA™ 3 计算单元架构**

![](whitepaper-assets/_page_4_Diagram_5.jpeg)

图 4. AMD CDNA 3 架构中增强型计算单元（CU）的概念框图

指令缓存由两个 CU 共享，容量较上一代翻倍，采用容量为 64KB 的 8 路组相联数据阵列。这种安排利用了一个事实：绝大多数时间里，多个 CU 组会执行相同的指令流，因此其总体效果是在使裸片面积基本保持不变的同时，增加可缓存的指令窗口并提高命中率。AMD CDNA 3 CU 对源操作数缓存进行了代际改进，以提供更好的重用和带宽放大，使每次向量寄存器读取都能支持更多下游向量或矩阵运算。

AMD CDNA 3 CU 最大的改进在于矩阵核心，尤其着重于 AI 和机器学习：既提高了尖端训练和推理中常用的现有数据类型的吞吐量，也增加了全新的数据类型。提升机器学习性能最有效的手段之一是使用更紧凑的数据类型，这既可节省内存和缓存容量，又能提高吞吐量并降低功耗。十年前，大多数机器学习应用依赖 FP32，但随着时间推移，业界学会了使用越来越小的数据类型。为实现最佳训练性能，AMD CDNA 2 矩阵核心支持 FP16 和 BF16，同时为推理提供 INT8。如表 1 所示，AMD CDNA 3 矩阵核心将 FP16 和 BF16 的性能提高至三倍，同时为 INT8 带来 6.8x 的性能提升，比较对象是上一代 AMD Instinct™ MI250X 加速器。

如下方图 4 所示，AMD CDNA™ 3 计算单元是完整的、高度线程化的并行处理器核心，包含从指令获取和调度，到用于标量、向量和矩阵数据类型的执行单元，再到配有 L1 缓存和本地数据共享存储器（LDS）的加载/存储流水线等全部组成部分，后者构成了存储层次结构的起点。尽管这些计算单元在架构上与 AMD CDNA™ 2 架构中的计算单元相似，但核心各处都经过全面改进和重大变更，以利用几乎每个层级上更高的并行度，并在许多情况下使向量和矩阵工作负载的每 CU 性能提高一倍甚至三倍。

表 1. AMD Instinct™ MI300X GPU 与 Instinct MI250X GPU 在数值格式和吞吐量方面的代际理论峰值计算性能比较。MI300-11, MI325-019

| 计算类型 | MI300X &#124; MI325X (FLOPS/clock/CU) | MI250X (FLOPS/clock/CU) | MI300X &#124; MI325X GPU（峰值 TFLOP/s） | MI250X GPU（峰值 TFLOP/s） | MI300X &#124; MI325X 峰值加速比 |
|-------------|---------------------------------------|-------------------------|----------------------------------------|---------------------------|-----------------------------------|
| 矩阵 FP64 | 256                                   | 256                     | 163.4                                  | 95.7                      | 1.7x                              |
| 向量 FP64 | 128                                   | 128                     | 81.7                                   | 47.9                      | 1.7x                              |
| 矩阵 FP32 | 256                                   | 256                     | 163.4                                  | 95.7                      | 1.7x                              |
| 向量 FP32 | 256                                   | 128                     | 163.4                                  | 47.9                      | 3.4x                              |
| 矩阵 TF32 | 1024                                  | 不适用                     | 490.3                                  | 不适用                       | 不适用                               |
| 矩阵 FP16 | 2048                                  | 1024                    | 1307.4                                 | 383                       | 3.4x                              |
| 矩阵 BF16 | 2048                                  | 1024                    | 1307.4                                 | 383                       | 3.4x                              |
| 矩阵 FP8  | 4096                                  | 不适用                     | 2614.9                                 | 不适用                       | 不适用                               |
| 矩阵 INT8 | 4096                                  | 1024                    | 2614.9                                 | 383                       | 6.8x                              |

为了提升 AI 性能，业界不断探索新的数据类型，而 AMD CDNA 3 矩阵核心新增了对较新的 FP8 和 TF32 数据类型的全速率支持。TF32 这一名称在某种程度上名不副实，它实际上是 FP16 与 BF16 的混合形式。如下方图 5 所示，该数据格式为 19 位，将 FP16 中精度更高的 10 位尾数与 BF16 中范围更广的 8 位指数结合起来（再加上一位符号位）。TF32 数据类型的名称源于这样一个事实：对于几乎所有机器学习任务，它都可以轻松替代 FP32，在不造成任何精度问题的情况下提升性能，而 FP16 和 BF16 的表现则略有不同。例如，FP16 的数值范围对推荐模型和大语言模型而言效果不够理想，而 BF16 的尾数对于某些采用高动态范围表示的视觉工作负载来说又过小。

图 5. AMD CDNA™ 3 架构中的部分数值数据格式

TF32 数据类型旨在最大限度地提高易用性，而 FP8 数据类型则纯粹着眼于尽可能小的数据大小，以实现最高性能。AMD CDNA 3 架构计算单元支持 [OCP 8 位浮点规范](https://www.opencompute.org/documents/ocp-8-bit-floating-point-specification-ofp8-revision-1-0-2023-06-20-pdf) 中定义的两种 FP8 数据类型变体——一种具有 2 位尾数和 5 位指数，用于训练（E5M2）；另一种具有 3 位尾数和 4 位指数，用于推理（E4M3）。如上方表 1 所示，Instinct MI300X 和 MI325X 独立 GPU 的 FP8 理论峰值计算吞吐量为 FP32 峰值性能的 16X，同时，较小的数据类型使缓存和内存能够容纳更多参数和激活值，这对于不断突破能力边界的前沿大语言模型（LLM）至关重要。

最后，AMD 矩阵核心技术现在能够高效处理稀疏数据，利用矩阵 INT8、FP8、FP16、BF16 来优化机器学习工作负载。在许多神经网络中，数据中的零值占比很高——这在大多数 LLM 等基于 Transformer 的网络中的注意力模块，以及基于卷积的网络中都很常见。矩阵核心可以利用每组四个输入值中至少有两个值为零的情况（50% 及以上稀疏度）。稀疏的非零数据以紧凑、稠密的形式表示，并通过附加元数据跟踪其位置。这种数据的稠密表示可以直接适配矩阵核心流水线，使计算吞吐量翻倍，达到每个 CU 每时钟周期高达惊人的 8K 次运算。

AMD CDNA 3 计算单元中的 LDS 仍保持为 64KB，与 AMD CDNA 2 计算单元相似。L1 向量数据缓存负责向向量寄存器文件和 LDS 提供数据，并使执行单元保持充分利用。随着 AMD CDNA 3 计算单元的吞吐量显著提高，向量数据缓存也在多个方面得到大幅改进以跟上步伐，这并不令人意外。缓存行大小翻倍至 128B，这也使 L1 数据缓存容量随之翻倍至 32KB，并提高了命中率，减轻了外层缓存的压力。此外，从数据缓存到核心本身的请求总线以及来自 L2 的填充路径也相应拓宽，以匹配新的缓存行大小，使到核心的带宽翻倍。有一点保持不变：向量数据缓存采用非常宽松的一致性模型，需要显式同步才能提供强一致性和顺序性保证。

# **AMD CDNA™ 3 架构的存储系统**

在许多方面，AMD CDNA 3 架构最大的代际变化位于计算单元之外的存储层次结构中；该结构经过了彻底的架构重设计，以充分利用异构 chiplet，并为 APU 产品中同封装的 CPU chiplet 实现缓存一致性。此次存储层次结构重设计真正始于 XCD 内部的共享 L2 缓存，但也触及了几乎所有其他方面。随着 AMD Infinity Cache™ 技术的加入，L2 缓存的角色发生了根本变化；Infinity Cache 是位于有源 I/O 裸片（IOD）上的末级缓存（LLC）。下方图 6 展示了存储架构。一些更偏向内存的功能已从 L2 中移除并转移至 AMD Infinity Cache 技术，另一些方面则是新增功能，或者变得更加重要。例如，L2 承担了关键的新角色，因为它是由硬件自动维护一致性的最低级别缓存。同时，它也经过重设计，可持续向 CU 提供种类更丰富的资源，同时使 CU 免受一致性流量的干扰，并优化与 AMD Infinity Fabric 网络的接口。

图 6. AMD CDNA™ 3 架构的存储架构图

#### **图例**

绿线表示 **L2 到 XCD**，51.6 TB/s（汇总）

黄线表示 **LLC 到 XCD**，17.2 TB/s（汇总）

L2 是容量为 4MB 的 16 路组相联缓存，通过 16 个各为 256KB 的通道实现大规模并行。L2 缓存由全部 38 个计算单元共享，为下层指令缓存和数据缓存的请求提供服务。在读取端，每个通道都可以读出一条 128 字节的缓存行，L2 缓存每周期可持续处理来自不同 CU 的四个请求，使每个 XCD 的总吞吐量达到 2KBytes/时钟周期。这 16 个通道各自仅支持半行、即 64 字节的写入，每时钟周期接收一个来自 Infinity Fabric 的填充请求。AMD CDNA 2 架构实际上为每个 L2 缓存配备了 32 个通道，但最多只有两个实例，而 AMD CDNA 3 架构总计最多有八个实例，汇总读取带宽最高可达 34.4 TB/s。

L2 采用写回和写分配设计，旨在合并并减少溢出到外部、经由 AMD Infinity Fabric 访问 AMD Infinity Cache 的次数。L2 本身在一个 XCD 内保持一致性。Infinity Cache 包含一个覆盖多个 XCD 的 L2 缓存的窥探过滤器，使来自其他 XCD 的绝大多数一致性请求都能在 Infinity Cache 处得到解决，而不会干扰

异构集成使 AMD CDNA 3 架构能够纳入大量专用于存储层次结构的硅面积。IOD 采用台积电的 6nm 工艺制造，并垂直堆叠于一对 XCD 的下方。它们包含全新的 AMD Infinity Cache，以及连接封装内存储器的 HBM3 接口，并通过 AMD Infinity Fabric 网络连接到系统其余部分。

L2 充当每个 XCD 的单一接口点，在流量溢出至 IOD 之前，合并进出 38 个 CU 的所有本地存储流量。通道这一概念源自 L2（每个 L2 包含 16 个通道），但在 IOD 以及更远端的其余存储层次结构中也都至关重要。每个 L2 通过一组十六个通道连接到 IOD，每个通道宽 64 字节，因此在 IOD 接口处，每个 XCD 的总宽度为 1K 字节。

AMD Infinity Cache 是 AMD CDNA 3 架构中一个全新的庞大结构，它通过增加缓存带宽并减少片外内存访问次数，提升代际性能和效率。通常，GPU 缓存与内存控制器联系更紧密，并在物理位置上与其共置，这在 AMD CDNA 3 架构中尤为明显。AMD Infinity Cache 经过精心设计，是一种共享的内存侧缓存，这意味着它缓存的是内存的内容，无法保存从更低级别缓存中逐出的脏数据。这带来两项显著优势。首先，AMD Infinity Cache 不参与一致性维护，也无需吸收或处理任何窥探流量，从而显著提高效率，并降低对较低级别缓存进行窥探的延迟。其次，它实际上能够缓存名义上不可缓存的内存，例如 I/O 缓冲区。

与 L2 缓存一样，AMD Infinity Cache 也是 16 路组相联缓存，并围绕通道概念构建。每个 HBM 内存堆栈都关联 16 个并行通道。每个通道宽 64 字节，并连接 2 MB 的数据阵列；这些阵列分为多个 bank，以持续支持同时读写。四个 IOD 总共有八个 HBM 堆栈，合计 128 个通道或 256MB 的数据容量。Infinity Cache 的峰值带宽达到惊人的 17.2 TB/s，几乎与上一代 L2 缓存的总带宽相当，为整个存储层次结构带来了可喜的补充。

在 AMD Infinity Cache 之外，每个 IOD 通过封装扇出连接到两个内存堆栈。AMD CDNA 3 架构将 AMD Instinct™ MI300X 和 MI300A 产品的接口从 HBM2E 升级至 HBM3，并为 Instinct MI325X GPU 升级至最新的 HBM3E。对于 Instinct MI300X 和 MI300A 处理器，内存控制器驱动运行速率为 5.2 Gbps 的总线，每个堆栈在 Instinct MI300X GPU 上包含 24GB 内存，在 Instinct MI300A 上包含 16GB 内存。总计，每个加速器的 HBM3 内存在 Instinct MI300X GPU 上为 192GB，在 Instinct MI300A APU 上为 128GB，两者的理论峰值内存带宽均达到惊人的 5.3 TB/s。MI300-13, MI300-14

对于 Instinct MI325X GPU，内存控制器驱动运行速率为 6.0 Gbps 的总线，每个堆栈包含 32GB 内存，HBM3E 内存总容量为 256GB，同时支持高达惊人的 6.0 TB/s 理论峰值内存带宽。MI325-001A

此外，在 Instinct MI300A APU 中，HBM3 内存是统一的，并由 GPU 和 CPU 共享，从而大幅降低延迟并提高通信吞吐量。如下方图 7 所示，这还在系统层面带来了收益：省去了互连以及 DDR 内存，节省了空间和功耗。

AMD Instinct™ MI300 系列 GPU 包含 6-8 个 XCD，可通过空间分区呈现为多个虚拟 GPU。在最简单的情况下，如下方图 8 所示，GPU 呈现为单个处理器，使所有 XCD 为单个用户或问题工作。另一个极端是，GPU 可以划分为与 XCD 数量相同的分区，各自独立运行。在此示例中，每个 XCD 都可以对单独的输入查询流执行推理，并在提供并发能力的同时实现更强的隔离。AMD Instinct MI300X 独立 GPU 最多可配置八个分区，每个 XCD 一个分区；而 AMD Instinct MI300A APU 最多有三个分区，每个分区包含两个 XCD。AMD Instinct MI300 系列 GPU 支持单根 I/O 虚拟化（SR-IOV），可隔离虚拟功能（VF），防止某个 VF 访问物理功能（PF）或其他 VF 的信息或状态。除了 GPU 分区，Instinct MI300X 独立 GPU 上的 HBM 也可以分区。这称为每插槽 NUMA 分区，即 NPS；HBM 可划分为一个或四个分区，其配置独立于 GPU 分区。内存分区数量必须等于或小于 GPU 分区数量。例如：NPS4 内存分区可以与四个或八个 GPU 分区组合使用。

图 7. 基于 AMD CDNA™ 3 架构的 APU 统一内存架构与 AMD CDNA™ 2 架构的比较

## **AMD Instinct™ MI300A APU：全球首款为更高水平而设计的数据中心 APU**

![](whitepaper-assets/_page_11_Diagram_3.jpeg)

下方示例展示了 HBM 统一内存空间、分区以及插槽物理内存映射。

![](whitepaper-assets/_page_12_Diagram_4.jpeg)

![](whitepaper-assets/_page_12_Diagram_5.jpeg)

#### **CPU 与加速器内存**

- 128 GiB DRAM
- 在 HBM 堆栈之间交错：沿物理内存空间每隔 4KiB 切换一个堆栈
- 所有分配均由操作系统控制：加速器驱动是操作系统内存管理器的客户端

#### **图例**

(a) 单分区：SPX, NPS 1

(b) 三分区：TPX, NPS 1

Instinct MI300X XCD

SPX 计算与 CPU 分区

TPX 计算分区（TPX-0, TPX-1, TPX-2）

CPU 分区

Instinct MI300A CCD

NPS1 分区

#### **插槽物理内存映射**

![](whitepaper-assets/_page_12_Figure_11.jpeg)

图 8. AMD Instinct™ MI300 系列产品面向虚拟化环境的空间分区示意图

### **AMD Instinct™ MI300A APU：分区示例**

## **AMD Instinct™ MI300X 和 MI325X GPU：分区与虚拟化**

(a) 单分区：SPX, NPS 1

每个分区 8 个 XCD / 每个 VM 8 个 XCD，每个分区 192 GB / 每个 VM 192 GB

(c)

四分区：QPX, NPS 1 & 4 每个分区 2 个 XCD / 每个 VM 2 个 XCD，每个分区 48 GB / 每个 VM 48 GB

(a) 八分区：CPX, NPS 1

每个分区 1 个 XCD / 每个 VM 1 个 XCD，每个分区 24 GB / 每个 VM 24 GB

(b) 双分区：DPX, NPS 1

每个分区 4 个 XCD / 每个 VM 4 个 XCD，每个分区 96 GB / 每个 VM 96 GB

#### **图例**

# **通信与扩展**

要构建世界上规模最大的百亿亿次级超级计算机和能够推动技术前沿的 AI 系统，单个处理器永远不够。相反，架构师必须关注整个系统——从芯片到平台设计，再到机架，最终到数据中心层面。AMD CDNA™ 2 架构采用了第 3rd 代 AMD Infinity 架构，包括用于封装内部、封装之间以及连接主机处理器的 AMD Infinity Fabric™ 技术，实现了能力上的巨大飞跃。AMD CDNA 3 架构在封装内更广泛地使用第 4th 代 Infinity 架构互连网络，将通信和扩展能力提升至新的水平，并全面增强了效率和性能。不过，AMD CDNA 3 系列的异构集成为 AMD 提供了独特机会，可以分别通过 AMD Instinct™ MI300X 和 MI325X 独立 GPU，以及 AMD Instinct MI300A APU，在两个不同方向上推进可扩展性。

对于 AMD CDNA 3 架构，通信链路经过系统性增强，运行速率最高可达 32Gbps，并重新分布于各个 IOD。每个 IOD 包含两条 16 通道的双向封装间 AMD Infinity Fabric 链路，用于连接其他 AMD 加速器。其中一条链路为多用途链路，可配置为 x16 PCIe® Gen 5，以实现纯 I/O 功能。

图 9. AMD Instinct™ MI300X 独立 GPU 平台的 8 插槽 GPU 设计

### **AMD Instinct MI300X 和 MI325X 平台：8 OAM + AMD UBB 节点示例**

AMD Instinct MI300X 和 MI325X 平台为旗舰 AI 训练和推理拓扑提供高效的外形规格，采用如下图所示的 8 GPU MI300X 节点。

浅蓝色表示 AMD Infinity Fabric™ 双向 CPU 到 CPU 链路 黄线表示 PCIe® Gen5 红线表示 AMD Infinity Fabric™ 双向链路

![](whitepaper-assets/_page_15_Diagram_4.jpeg)

如上方图 9 所示，Instinct MI300X 和 MI325X 独立 GPU 使用这七条高带宽、低延迟的 AMD Infinity Fabric 链路，组成一个全互连的 8 GPU 系统。每个 GPU 还通过一条 x16 PCIe® Gen 5 链路连接到主机 CPU。这种方法通常采用 OCP 通用基板（UBB）外形规格，它基于多种行业标准技术，使系统易于构建和部署。与上一代相比，这种 8 GPU 节点对于 allreduce 和 allgather 等通信模式在本质上更快、更高效，这些模式用于机器学习中的梯度求和和数据并行分片。

对于 Instinct MI300A APU，CPU 核心与统一内存的封装内集成带来了更具变革性的影响。在上一代中，AMD EPYC™ 处理器和 Instinct MI250X GPU 通过两条 AMD Infinity Fabric 链路连接，吞吐量为 144GB/s，而这两个器件及其关联内存之间存在封装到封装的延迟。在 Instinct MI300A APU 上，封装内 AMD Infinity Fabric 以 chiplet 级延迟和接口吞吐量，将加速器复合裸片（XCD）和 CPU 复合裸片（CCD）直接连接至共享 Infinity Cache 和 8 堆栈 HBM3。

在节点层面，Instinct MI300A APU 还提供了比上一代更高的处理器间互连带宽。许多 HPC 系统着重采用 4 处理器节点，如下方图 10 所示，每个处理器均使用两条 AMD Infinity Fabric 链路与其他处理器全互连，带宽为 256GB/s。

### **AMD Instinct™ MI300A：4 APU 节点示例**

采用 Instinct MI300A APU 的旗舰 HPC 拓扑

![](whitepaper-assets/_page_17_Diagram_4.jpeg)

图 10. 典型 AMD Instinct™ MI300A APU 平台设计，包含通过 AMD Infinity Fabric™ 链路连接的 4 个 APU

浅蓝线表示 USB 黄线表示 PCIe® Gen5 红线表示 AMD Infinity Fabric™ 深灰线表示 SPI

# **面向 AMD INSTINCT 加速器的 AMD ROCm™ 软件栈**

图 11. 面向加速计算的 AMD ROCm™ 开放软件平台是一套全面的开源 API、编译器、库和开发工具集合

对于加速计算，尤其是大规模加速计算，软件对系统的成功至关重要。稳健的软件栈和健康的生态系统能够释放软件开发者和客户的创造力与能力。如下方图 11 所示，AMD ROCm™ 软件战略以开源为基础，使开发者和客户能够查看软件栈，并能够按自身需求对其进行改进和调整，从而为社区赋能。

绿线表示 MIT/BSD 许可证 黄线表示 Apache 许可证 红线表示 GPL 许可证

#### **图例**

![](whitepaper-assets/_page_18_Diagram_4.jpeg)

AMD 开源 ROCm 软件平台使加速计算社区能够在稳健、灵活且专为可扩展性设计的软件栈之上进行创新。ROCm 生态系统由模块化的高性能框架、库和编译器组成。这些组件协同工作，充分发掘异构架构的潜力。该平台的开源理念为开发者提供完整的可见性，同时支持定制与协同开发。用户可以根据自身工作负载和规模需求，优化 ROCm 软件平台的运行时、编程模型和实用工具。

ROCm 提供低阻力的可移植性、简化的可编程性与易用性，并通过对主流框架的即插即用式支持，缩短获得结果的时间。ROCm 丰富的高性能软件工具、硬件抽象和跨平台能力可提高生产力，并帮助在不同环境中实现最高性能。覆盖异构基础设施的简化编程模型有助于加快开发周期，并实现从原型到生产的快速转化。

AMD 不断扩大的优化应用程序库，得益于与 HPC 和 AI 行业领先合作伙伴的密切协作。ROCm 开放软件平台和 HIP 跨平台编程模型通过开放设计与开发促进创新。AMD 持续参与并贡献于 OpenXLA、Triton 和 MLIR 等多硬件开源项目，以塑造性能可移植性标准的未来。对生态系统计划的持续投入，旨在使 AI 在各种计算环境中运行得更快、更具可扩展性和灵活性。

AMD ROCm 的基础构件是异构计算可移植性接口（Heterogeneous-computing Interface for Portability，HIP）的运行时、API 和语言。HIP 语言类似于 C++，顾名思义，该工具链旨在让使用 HIP 的单一代码库能够为 AMD 及其他公司的 GPU 生成高性能代码。HIP 背后的理念是：可移植性与性能均来自高度调优的库和代码生成器的结合，从而使异构应用程序的编写或转换变得容易。

上方图 11 所示的 AMD ROCm 软件栈由一组驱动程序、开发工具和 API 组成，可支持从底层 kernel 到终端用户应用程序的 GPU 编程。下方图 12 展示了 AMD ROCm 开放生态系统中的主要库，涵盖稀疏矩阵、迭代求解器、随机数生成和快速傅里叶变换等基本计算模式。以 MIOpen 为例，它是 AMD 的高性能机器学习原语库，提供神经网络中常用操作的 GPU 优化实现，例如卷积、批归一化、激活函数、池化等。通过 HIP 接口使用这些库，有助于确保 AMD Instinct 加速器达到预期性能。

| 库     | 说明                                                         | 源代码                                                     |
|-------------|---------------------------------------------------------------------|------------------------------------------------------------|
| CK          | 面向机器学习工作负载中性能关键 kernel 的编程模型 | https://github.com/ROCm/composable_kernel |
| rocBLAS     | 基本线性代数子程序                                    | https://github.com/ROCm/rocBLAS |
| rocFFT      | 快速傅里叶变换库                                       | https://github.com/ROCm/rocFFT |
| rocPRIM     | 底层优化并行原语                             | https://github.com/ROCm/rocPRIM |
| rocRAND     | 随机数生成器库                                     | https://github.com/ROCm/rocRAND |
| rocSOLVER   | Lapack 例程的实现                                   | https://github.com/ROCm/rocSOLVER |
| hipSPARSELt | 用于稀疏计算的基本线性代数子程序             | https://github.com/ROCm/hipSPARSELt |
| rocThrust   | C++ 并行算法库                                     | https://github.com/ROCm/rocThrust |
| MIOpen      | 深度学习求解器库                                        | https://github.com/ROCm/MIOpen |
| RCCL        | 基于 MPI 对应功能的通信原语库      | https://github.com/ROCm/rccl |
| MIGraphX    | 加速机器学习模型推理的图推理引擎          | https://github.com/ROCm/AMDMIGraphX |

图 12. AMD ROCm™ 软件核心库——源代码信息

图 13. AMD ROCm™ 源代码与文档

如需进一步了解 ROCm 源代码和文档，请参阅下方图 13。

AMD Instinct™ GPU 为 PyTorch、TensorFlow 和 JAX 等机器学习和深度学习框架提供集成支持。这些框架经过优化，可利用 AMD Instinct GPU 硬件扩展（MIOpen、ROCm 库），并提供与 ONNX Runtime 的互操作性，以实现跨后端优化。

AMD 通过在多个层级进行广泛优化，加速 GPU 上的机器学习工作负载：

- 底层库：MIOpen、rocBLAS 及 AMD 创建的其他库均经过精细调优，可提升 TensorFlow 和 PyTorch 等机器学习框架所用的各个算子与原语的性能。
- 中间表示：OpenXLA 和 Triton 等基于编译器的中间表示（IR）对计算图进行图级和节点级优化，以针对 AMD 硬件调优性能。这实现了跨平台可移植性。

这些跨越算子、模型和硬件的多层次端到端优化，在 AMD GPU 上提供了高性能、灵活且面向未来的机器学习加速能力。

#### **AMD ROCm™ 6 及其为基于 AMD CDNA™ 3 架构的加速器启用的关键功能：**

随着 ROCm 6 的推出，AMD 为最新的 AMD Instinct™ MI300 系列加速器启用了以下功能：

- 1. 性能优化：新增和改进的 FP64 矩阵运算与高级缓存处理，以及改进的 kernel 启动延迟和运行时
- 2. ROCm 6 在 AMD Instinct MI300 系列 GPU 上带来对 TF32 和 FP8 数据类型的支持
- 3. ROCm 6 引入新的 hipSparseLT 库，支持使用稀疏核心
- 4. 助力开发者成功：AMD Infinity Hub 提供可直接下载的预打包 HPC 和 AI/ML 框架；工具得到精简和改进。

如需了解有关 AMD ROCm 开放软件平台和 AMD Instinct GPU 支持软件的更多信息，请访问 [AMD.com/ROCm](http://AMD.com/ROCm)。

下方表 2 提供了 AMD Instinct MI300 系列加速器的产品规格和特性。

# **AMD INSTINCT™ MI300 系列产品阵容**

表 2. AMD Instinct™ MI300 系列加速器的规格和特性

| 特性                        | AMD Instinct MI300A APU             | AMD Instinct MI300X GPU             | AMD Instinct MI325X GPU             |
|--------------------------------|-------------------------------------|-------------------------------------|-------------------------------------|
| 架构                   | AMD CDNA 3                          | AMD CDNA 3                          | AMD CDNA 3                          |
| 加速器复合裸片（XCD） | 6                                  | 8                                  | 8                                  |
| 计算单元                  | 228                                | 304                                | 304                                |
| 流处理器              | 14,592                             | 19,456                             | 19,456                             |
| 矩阵核心                   | 912                                | 1,216                              | 1,216                              |
| 最高引擎时钟（峰值）        | 2,100 MHz                          | 2,100 MHz                          | 2,100 MHz                          |
| AMD “ZEN 4” CPU CHIPLET（CCD） | 3                                  | 不适用                                 | 不适用                                 |
| “ZEN 4” X86 核心总数                         | 24                               | NA                               | NA                               |
| CPU 与 GPU 之间的统一内存                 | 是                              | NA                               | NA                               |
| 晶体管数量 性能（理论峰值） | 146 十亿                      | 153 十亿                      | 153 十亿                      |
| FP64 向量                                     | 61.3 TF                          | 81.7 TF                          | 81.7 TF                          |
| FP32 向量                                     | 122.6 TF                         | 163.4 TF                         | 163.4 TF                         |
| FP64 矩阵                                     | 122.6 TF                         | 163.4 TF                         | 163.4 TF                         |
| FP32 矩阵                                     | 122.6 TF                         | 163.4 TF                         | 163.4 TF                         |
| TF32 矩阵 &#124; TF32 （稀疏）              | 490.3 TF &#124; 980.6 TF         | 653.7 TF &#124; 1,307.4 TF       | 653.7 TF &#124; 1,307.4 TF       |
| FP16 &#124; FP16 （稀疏）                     | 980.6 TF &#124; 1,961.2          | 1,307.4 TF &#124; 2,614.9 TF     | 1,307.4 TF &#124; 2,614.9 TF     |
| BF16 &#124; BF16 （稀疏）                     | 980.6 TF &#124; 1,961.2          | 1,307.4 TF &#124; 2,614.9 TF     | 1,307.4 TF &#124; 2,614.9 TF     |
| FP8 &#124; FP8 （稀疏）                       | 1,961.2 TF &#124; 3,922.3 TF     | 2,614.9 TF &#124; 5,229.8 TF     | 2,614.9 TF &#124; 5,229.8 TF     |
| INT8 &#124; INT8 （稀疏） 内存              | 1,961.2 TOPs &#124; 3,922.3 TOPs | 2,614.9 TOPs &#124; 5,229.8 TOPs | 2,614.9 TOPs &#124; 5,229.8 TOPs |
| 内存容量                                 | 128GB HBM3                       | 192 GB HBM3                      | 256 GB HBM3E                     |
| 内存接口                                | 1024 位 x 8 个 HBM3 堆栈        | 1024 位 x 8 个 HBM3 堆栈        | 1024 位 x 8 个 HBM3E 堆栈       |
| 内存时钟                                    | 5.2 GT/s                         | 5.2 GT/s                         | 6.0 GT/s                         |
| 内存带宽（峰值）                         | 最高 5.3 TB/sec                 | 最高 5.3 TB/sec                 | 最高 6.0 TB/sec                 |
| L1 缓存                                        | 32 KiB                           | 32 KiB                           | 32 KiB                           |
| L2 缓存                                        | 4 MB                             | 4MB                              | 4MB                              |
| AMD INFINITY CACHE™                             | 256 MB                           | 256MB                            | 256MB                            |
| 纵向扩展 &#124; 横向扩展 设备 I/O 连接 P2P 环形拓扑峰值总和 | AMD Instinct MI300A APU 4x16 AMD Infinity Fabric™ 链路 4x16 PCIe® Gen 5 或 AMD Infinity Fabric™ 链路 | AMD Instinct MI300X GPU 7 x16 AMD Infinity Fabric™ 链路 1x16 PCIe® Gen 5 连接主机 CPU | AMD Instinct MI325X GPU 7 x16 AMD Infinity Fabric™ 链路 1x16 PCIe® Gen 5 连接主机 CPU |
| I/O 带宽峰值总和                                       | 384 GB/S (4 APUs)                                                                                      | 896 GB/s (8 GPUs)                                                                     | 896 GB/s (8 GPUs)                                                                     |
| I/O 带宽                                                            | 1024 GB/s                                                                                              | 1024 GB/s                                                                             | 1024 GB/s                                                                             |
| 总线接口 虚拟化                                             | PCIe® Gen 5 支持                                                                                    | PCIe® Gen 5 支持                                                                   | PCIe® Gen 5 支持                                                                   |
| SR-IOV 支持                                                           | 是                                                                                                    | 是                                                                                   | 是                                                                                   |
| 分区                                                               | 最多 3                                                                                                | 最多 8                                                                               | 最多 8                                                                               |
| 解码器 RAS 功能                                                    | HVEC/H.265, AVC/H.264, V1 或 AV1                                                                      | HVEC/H.265, AVC/H.264, V1 或 AV1                                                     | HVEC/H.265, AVC/H.264, V1 或 AV1                                                     |
| 全芯片 ECC                                                            | 是                                                                                                    | 是                                                                                   | 是                                                                                   |
| 页面退役                                                          | 是                                                                                                    | 是                                                                                   | 是                                                                                   |
| 页面规避 板卡设计 &#124; 封装                             | 是                                                                                                    | 是                                                                                   | 是                                                                                   |
| 外形规格                                                              | SH5 插槽                                                                                             | OAM                                                                                   | OAM                                                                                   |
| 散热                                                                  | 被动散热与液冷                                                                                     | 被动散热与液冷                                                                    | 被动散热与液冷                                                                    |
| 最大功耗                                                                | 550W 或 760W                                                                                           | 750W                                                                                  | 1000W                                                                                 |

# **结论**

AMD CDNA™3 架构以此前一代百亿亿次级架构为基础，利用异构集成将传统计算与加速计算统一起来，大幅提升性能和效率。先进的 3D 封装使计算、内存和通信资源能够在十几个或更多专用芯粒之间重新划分和优化，所有芯粒均通过 AMD Infinity Fabric™ 技术互连，从而打造出创新的 AMD Instinct™ MI300 系列加速器。

Instinct MI300A APU 的异构封装能够将基于 AMD "Zen 4" x86 的 CPU 芯粒与 AMD CDNA 3 XCD 芯粒组合成单一 APU 计算平台，在两者之间实现完全的缓存一致性和统一内存。这一变化要求重新思考整体架构中内存和通信的许多方面。不过，统一架构在数据中心领域绝对具有开创性意义，为开发者和客户解决令人振奋的新计算问题提供了创新机遇。

3D 封装对于全面提升性能也至关重要。例如，通过转向数量过多、专门用于计算的 XCD，Instinct MI300X 和 MI325X 独立 GPU 提供的峰值理论吞吐量最高可达上一代的 6.8X：单精度 (FP32) 和双精度 (FP64 Matrix) 均为 163.4 TFLOP/s，用于机器学习的 8 位精度 (FP8) 超过 2.5 PFLOP/s。MI300-11。MI325- 019 与此同时，AMD CDNA 3 架构纳入了高效处理 4:2 稀疏数据、用于机器学习的 FP8 数值格式等新功能，以进一步提升效率和性能。

AMD CDNA 3 的内存层次结构和通信机制因资源重新划分而发生了根本变化，并以高效一致性为关键目标，迁移到了新的 I/O 裸片 (IOD) 中。这些专用硅片集成了全新的大容量 256MB AMD Infinity Cache™，由传统计算单元和加速计算单元共享，从而提高带宽并实现便捷的数据共享。这一新缓存又使缓存层次结构的较低层能够针对专用的大本地带宽进行优化。外部内存也由传统计算单元和加速计算单元以一致的方式共享，并升级为更快的 HBM3 接口，在 Instinct MI300X 独立 GPU 上提供 5.3TB/s 的峰值理论带宽和最高 192GB 的容量。

这种异构资源重新划分对封装内部以及系统中处理器之间的通信都提出了新要求。AMD Infinity Fabric 技术是先进 3D 封装的关键，它通过规模庞大、带宽为 4TB/s 的互连结构将所有组件连接起来，在加速计算单元、传统计算单元以及 AMD Infinity Cache 和 HBM3 等更广泛的内存层次结构之间实现低延迟、一致性通信。在系统层面，外部接口的速度相较上一代更快，还支持构建全互连的 4 APU 和 8 GPU 平台，以更高效地处理关键通信算法。

总体而言，AMD CDNA 3 的架构改进使 AMD 能够打造 AMD Instinct MI300 系列产品家族，在多个方向推动创新。专用的 Instinct MI300X 和 MI325X 独立 GPU 针对最大化计算能力和极致机器学习工作负载量身打造，而 Instinct MI300A APU 则是首款数据中心 APU，为 HPC 构建了效率极高的系统级架构。这一产品家族的丰富选择让客户受益匪浅：他们可以依靠 AMD 推动计算前沿发展，并为最关键的新兴计算问题与机遇找到合适的解决方案。

有关 AMD Instinct MI300 系列产品的更多信息，请访问 [AMD.com/INSTINCT](http://AMD.com/INSTINCT)。

#### **尾注**

MI300-11- AMD Performance Labs 截至 2023 年 11 月 11th 日对 AMD Instinct™ MI300X (750W) GPU 进行了测量；该 GPU 采用 AMD CDNA™ 3 5nm | 6nm FinFET 工艺技术设计，在 2,100 MHz 峰值加速引擎时钟下，得到 163.4 TFLOPS 的峰值理论双精度 (FP64 Matrix)、81.7 TFLOPS 的峰值理论双精度 (FP64)、163.4 TFLOPS 的峰值理论单精度矩阵 (FP32 Matrix)、163.4 TFLOPS 的峰值理论单精度 (FP32)、653.7 TFLOPS 的峰值理论 TensorFloat-32 (TF32)、1307.4 TFLOPS 的峰值理论半精度 (FP16)、1307.4 TFLOPS 的峰值理论 Bfloat16 格式精度 (BF16)、2614.9 TFLOPS 的峰值理论 8 位精度 (FP8)，以及 2614.9 TOPs 的 INT8 浮点性能。

针对 AMD Instinct™ MI250X (560W) 128GB HBM2e OAM 加速器计算得出的结果如下；该加速器采用 AMD CDNA™ 2 5nm FinFET 工艺技术设计，在 1,700 MHz 峰值加速引擎时钟下，得到 95.7 TFLOPS 的峰值理论双精度 (FP64 Matrix)、47.9 TFLOPS 的峰值理论双精度 (FP64)、95.7 TFLOPS 的峰值理论单精度矩阵 (FP32 Matrix)、47.9 TFLOPS 的峰值理论单精度 (FP32)、TF32（不适用）、383.0 TFLOPS 的峰值理论半精度 (FP16)、383.0 TFLOPS 的峰值理论 Bfloat16 格式精度 (BF16)、FP8（不适用），以及 383.0 TOPs 的 INT8 浮点性能。\* MI200 系列 GPU 不支持 TF32、FP8 或稀疏性

MI300-13：AMD Performance Labs 截至 2023 年 11 月 7 日针对 AMD Instinct™ MI300X OAM 加速器 750W（192 GB HBM3）进行了计算；该加速器采用 AMD CDNA™ 3 5nm FinFet 工艺技术设计，得到 192 GB HBM3 内存容量和 5.325 TFLOPS 的峰值理论内存带宽性能。MI300X 内存总线接口为 8,192（1024 位 x 8 个裸片），内存数据速率为 5.2 Gbps，总峰值内存带宽为 5.325 TB/s（8,192 位内存总线接口 \* 5.2 Gbps 内存数据速率/8）。

MI300-14：AMD Performance Labs 截至 2023 年 11 月 7 日针对 AMD Instinct™ MI300A APU 加速器 760W（128 GB HBM3）进行了计算；该加速器采用 AMD CDNA™ 3 5nm FinFet 工艺技术设计，得到 128 GB HBM3 内存容量和 5.325 TFLOPS 的峰值理论内存带宽性能。MI300A 内存总线接口为 8,192（1024 位 x 8 个裸片），内存数据速率为 5.2 Gbps，总峰值内存带宽为 5.325 TB/s（8,192 位内存总线接口 \* 5.2 Gbps 内存数据速率/8）。AMD Instinct™ MI250 (500W) / MI250X (560W) OAM 加速器（128 GB HBM2e）采用 AMD CDNA™ 2 6nm FinFet 工艺技术设计，得到 128 GB HBM3 内存容量和 3.2 TFLOPS 的峰值理论内存带宽性能。MI250/MI250X 内存总线接口为 8,192（4,096 位乘以 2 个裸片），内存数据速率为 3.20 Gbps，总内存带宽为 3.277 TB/s ((3.20 Gbps\*(4,096 bits\*2))/8)。服务器制造商提供的配置可能不同，从而产生不同结果。

AMD Instinct™ MI250 (500W) / MI250X (560W) OAM 加速器（128 GB HBM2e）采用 AMD CDNA™ 2 6nm FinFet 工艺技术设计，得到 128 GB HBM3 内存容量和 3.277 TFLOPS 的峰值理论内存带宽性能。MI250/MI250X 内存总线接口为 8,192（4,096 位乘以 2 个裸片），内存数据速率为 3.20 Gbps，总内存带宽为 3.277 TB/s ((3.20 Gbps\*(4,096 bits\*2))/8)。

MI300-15：AMD Instinct™ MI300X (750W) 加速器具有 304 个计算单元 (CU)、19,456 个流核心和 1,216 个矩阵核心。AMD Instinct™ MI250 (560W) 加速器具有 208 个计算单元 (CU)、13,312 个流核心和 832 个矩阵核心。AMD Instinct™ MI250X (500W/560W) 加速器具有 220 个计算单元 (CU)、14,080 个流核心和 880 个矩阵核心。

MI325-001A 声明：AMD Performance Labs 截至 2024 年 9 月 26th 日根据当前规格和/或估算进行了计算。AMD Instinct™ MI325X OAM 加速器将具有 256GB HBM3E 内存容量和 6 TB/s 的 GPU 峰值理论内存带宽性能。基于量产芯片的实际结果可能有所不同。

NVidia Hopper H200 (141GB) SXM GPU 加速器已公布的最高结果为 141GB HBM3E 内存容量和 4.8 TB/s 的 GPU 内存带宽性能。https://nvdam.widen.net/s/nb5zzzsjdf/hpc-datasheet-sc23-h200-datasheet-3002446

 NVidia Blackwell HGX B100 (192GB) 700W GPU 加速器已公布的最高结果为 192GB HBM3E 内存容量和 8 TB/s 的 GPU 内存带宽性能。

NVidia Blackwell HGX B200 (192GB) GPU 加速器已公布的最高结果为 192GB HBM3E 内存容量和 8 TB/s 的 GPU 内存带宽性能。

Nvidia Blackwell 规格参见 https://resources.nvidia.com/en-us-blackwell-architecture?\_gl=1\*1r4pme7\*\_gcl\_aw\*R0NMLjE3MTM5NjQ3NTAuQ2p3S0NBanc yNkt4QmhCREVpd0F1NktYdDlweXY1dlUtaHNKNmhPdHM4UVdPSlM3dFdQaE40WkI4THZBaWFVajFyTGhYd3hLQmlZQ3pCb0NsVElRQXZEX0J3RQ..\*\_gcl\_au\*MT IwNjg4NjU0Ny4xNzExMDM1NTQ3

MI325-019：基于 AMD Performance Labs 截至 2 月 2025 的内部测量和计算，对比了 AMD Instinct™ MI325X GPU (1000W) 与 AMD Instinct MI250X GPU (560W)：前者配备 256GB HBM3E，采用 AMD CDNA™ 3 5nm | 6nm FinFET 工艺技术，峰值加速引擎时钟为 2,100 MHz；后者配备 128GB HBM2e OAM 内存，采用 AMD CDNA 2 5nm FinFET 工艺技术，峰值加速引擎时钟为 1,700 MHz。

AMD Instinct MI325X 和 AMD Instinct MI250X 的峰值理论 TFLOPS 性能使用 FP64 双精度矩阵、FP64 双精度、FP32 单精度矩阵、FP32 单精度、TF32 tensor-float-32\*、FP16 半精度、BF16 Bfloat16 格式精度以及 FP8 8 位浮点\* 进行测量。相应的 TOPS 性能使用 INT8 8 位整数浮点进行测量。

AMD Instinct™ MI325X GPU 的结果：163.4 TFLOPS 的峰值理论双精度 (FP64 Matrix)、81.7 TFLOPS 的峰值理论双精度 (FP64)、163.4 TFLOPS 的峰值理论单精度矩阵 (FP32 Matrix)、163.4 TFLOPS 的峰值理论单精度 (FP32)、653.7 TFLOPS 的峰值理论 TensorFloat-32 (TF32)、1307.4 TFLOPS 的峰值理论半精度 (FP16)、1307.4 TFLOPS 的峰值理论 Bfloat16 格式精度 (BF16)、2614.9 TFLOPS 的峰值理论 8 位精度 (FP8)，以及 2614.9 TOPs 的 INT8 浮点性能。

AMD Instinct™ MI250X GPU 的结果：95.7 TFLOPS 的峰值理论双精度 (FP64 Matrix)、47.9 TFLOPS 的峰值理论双精度 (FP64)、95.7 TFLOPS 的峰值理论单精度矩阵 (FP32 Matrix)、47.9 TFLOPS 的峰值理论单精度 (FP32)、TF32（不适用）、383.0 TFLOPS 的峰值理论半精度 (FP16)、383.0 TFLOPS 的峰值理论 Bfloat16 格式精度 (BF16)、FP8（不适用），以及 383.0 TOPs 的 INT8 浮点性能。

AMD 针对 AMD Instinct MI325X 和 MI250X GPU，使用以下公式计算 TFLOPS 和 TOPS：计算 FLOPS 时，取最高 DPM 状态的引擎时钟，乘以每个 GPU 的 xx 个 CU。然后将所得数值乘以每个 CU 中的 xx 个流处理器。

然后，对于 MI325X，将该数值乘以 FP64 Matrix 的每时钟周期/每 CU 256 FLOPS 以确定 TFLOPS，乘以 FP64 的每时钟周期/每 CU 128 FLOPS 以确定 TFLOPS，乘以 FP32 Matrix 的每时钟周期/每 CU 256 FLOPS 以确定 TFLOPS，乘以 FP32 的每时钟周期/每 CU 256 FLOPS 以确定 TFLOPS，乘以 TF32 的每时钟周期/每 CU 1024 FLOPS 以确定 TFLOPS，乘以 FP16 的每时钟周期/每 CU 2048 FLOPS 以确定 TFLOPS，乘以 BF16 的每时钟周期/每 CU 2048 FLOPS 以确定 TFLOPS，乘以 FP8 的每时钟周期/每 CU 4096 FLOPS 以确定 TFLOPS，乘以 INT8 的每时钟周期/每 CU 4046 FLOPS 以确定 TOPS。将结果除以 100,000，得到 TFLOPS。

然后，对于 MI250X，将该数值乘以 FP64 Matrix 的每时钟周期/每 CU 256 FLOPS 以确定 TFLOPS，乘以 FP64 的每时钟周期/每 CU 128 FLOPS 以确定 TFLOPS，乘以 FP32 Matrix 的每时钟周期/每 CU 256 FLOPS 以确定 TFLOPS，乘以 FP32 的每时钟周期/每 CU 128 FLOPS 以确定 TFLOPS，乘以 FP16 的每时钟周期/每 CU 1024 FLOPS 以确定 TFLOPS，乘以 BF16 的每时钟周期/每 CU 1024 FLOPS 以确定 TFLOPS。对于 INT8，以每时钟周期/每 CU 1024 FLOPS 确定 TOPS。将结果除以 100,000，得到 TFLOPS（TF32、FP8 不可用）。将结果除以 100,000，得到 TFLOPS。

\* AMD Instinct MI200 系列 GPU 不支持 TF32、FP8 或稀疏性。

结果可能因配置、设置、使用情况及其他因素而有所不同 (MI325-019)。

**©2025 Advanced Micro Devices, Inc. 保留所有权利。AMD、AMD Arrow 标识、Radeon、Ryzen 及其组合均为 Advanced Micro Devices, Inc. 的商标。本文中使用的其他产品名称仅用于识别目的，可能是其各自所有者的商标。PID#2258402-B**
