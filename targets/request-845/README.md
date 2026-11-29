# A signed symmetric-Weyl displacement sum / 保留符号的对称Weyl位移求和

Status: **preparing**. The separate whole-source audit supports the preserved original draft. This checker compatibility revision awaits independent review and audit rebinding, actual pinned Lean elaboration, the closed-Prop check and protected maintainer admission. No proof receipt, completion or credit is issued.

状态：**准备中**。独立全文来源审计支持所保留的原始草稿；本次检查器兼容修订仍待独立复核和审计重新绑定、实际固定环境 Lean 编译、closed-Prop 检查及受保护的维护者准入。当前不接收此目标的固定证明提交，也未发放证明回执、完成状态或积分。

## Mathematics and value / 数学与价值

In odd cyclic dimension, for every normalized almost-flat SIC vector and every nonzero a, with Dₐᵦ=ω^(ab/2)XᵃZᵇ and division by two in Z/dZ, the sum over b≠0 of ⟨ψ,Dₐᵦψ⟩ is −√(d+1)⟨ψ,Xᵃψ⟩.

在奇数循环维数下，对归一化的几乎平坦 SIC 向量和每个非零 a，取 Dₐᵦ=ω^(ab/2)XᵃZᵇ，其中除以 2 在 Z/dZ 内进行，则对所有 b≠0 的重叠求和等于 −√(d+1)⟨ψ,Xᵃψ⟩。

Summing phase-sensitive Weyl overlaps is a stronger convention check than comparing SIC magnitudes. The sign and modular half are necessary for subsequent identities.

对含相位的 Weyl 重叠求和，比只验证 SIC 模长更严格；负号和模意义下的二分之一都是后续恒等式必需的约定。

## Proof contribution and credit / 证明贡献与署名

Use character orthogonality to select r=−a/2, apply reflection and the exact normalized shift equation, and subtract the b=0 term. Cover composite odd d where division by two remains valid.

利用特征正交性选出 r=−a/2，应用反射关系与准确的归一化移位方程，再减去 b=0 项。必须包括所有奇合数维数。

Bengtsson and Grassl posed the almost-flat SIC overlap conjecture in arXiv:2512.13201v1. The complete written proof and extensions used here are by Haobo Ma (Chrono AI) and Wenlin Zhang (NUS and Chrono AI), in their published version-2 note. Appleby–Dang–Fuchs supplied the quartic Fourier criterion; all existing Lean authors retain credit. These are formalization tasks for written results.

原始几乎平坦 SIC 重叠猜想由 Bengtsson 与 Grassl 在 arXiv:2512.13201v1 提出。这里采用 Haobo Ma（Chrono AI）与 Wenlin Zhang（NUS 与 Chrono AI）第二版论文中的完整书面证明及推广，并保留 Appleby–Dang–Fuchs 的四次 Fourier 判据和已有 Lean 作者署名。这些任务不宣称新的数学发现。

## Preparation route / 准备路线

Editorial priority: `next`. After the normalized shift supplier in request #843, or a proved equivalent, finite character projection and removal of the b=0 term yield the exact signed Weyl sum. This is a phase-convention bridge.

编辑建议：843或等价既有移位供应结果到位后，有限特征投影与b=0项相减给出精确带符号结论；它是相位约定桥接，不是又一个模长结论。

Prerequisites: Invertibility of two modulo odd integers and finite character projection; ZMod units, conjugate reflection, finite-sum removal and displacement phases.

数学背景：奇数模数中2可逆；有限特征投影；复共轭反射。Lean 背景：ZMod单位与逆；Finset求和删项；相位标量与矩阵位移定义桥接。

Effort: A focused phase sum once its supplier is available; include composite odd dimensions and the negative sign, rather than only a modulus.

工作性质：供应后较集中的相位求和；复合奇数维也必须包含。

Recorded source proof inputs or construction reuse: #843. These are editorial reuse routes; a complete equivalent proof may supply the same input. They add no CI or admission gate.

首个可核对步骤：先在奇数ZMod d中建立除以2，再把特征和投影到r=-a/2，使用反射、843并扣除b=0项。

记录的依赖只是原文证明输入或构造方法的复用路线，不新增 CI 或准入条件；完整等价证明也可提供同一输入。阶段性引理不能代替整个目标。

## Participate / 参与

Discuss the mathematics on the [existing shared request #845](https://github.com/the-omega-institute/trureturing-requests/issues/845). While this candidate is preparing, source and preparation corrections belong in protected target maintenance. For a currently admitted proof entry, see [request #563](../request-563/Target.lean) or [request #97](../request-97/README.md).

请在[已有共享请求 #845](https://github.com/the-omega-institute/trureturing-requests/issues/845)讨论数学；准备阶段的来源与命题修订走受保护的目标维护流程。现有可接收证明的入口是 [#563](../request-563/Target.lean) 和 [#97](../request-97/README.md)。

After actual pinned CI and maintainer admission, follow the [fixed-target contribution instructions](../../CONTRIBUTING.md): prove this exact closed proposition in `proofs/request-845/Solution.lean`, with optional helpers under `proofs/request-845/Modules/`. Retain every quantified case, assumption and conclusion. Target, environment and accepted proof bytes keep their existing authority.

实际固定环境 CI 与维护者准入完成后，按[固定目标贡献步骤](../../CONTRIBUTING.md)，在 `proofs/request-845/Solution.lean` 证明此精确闭合命题；辅助模块可放在 `proofs/request-845/Modules/`。保留全部量词、假设、结论及边界情形。

## Exact inputs / 精确输入

- [Target.lean](Target.lean), SHA-256 `f6462713cfc37afa41394941015eed79272406eb5ae4f52bf7d57de53fd968aa`.
- [Current author-side proposal](../../preparation/request-845/proposal.json) and [compatibility change record](../../preparation/request-845/compatibility-revision.json). The [original proposal](../../preparation/request-845/history/checker-compatibility-original/proposal.json), [original Target](../../preparation/request-845/history/checker-compatibility-original/Target.lean) and [original independent audit](../../preparation/request-845/history/checker-compatibility-original/audit.json) are preserved byte-for-byte; the [current audit file](../../preparation/request-845/audit.json) still covers that original proposal and is stale for this revision.
- Canonical title/body SHA-256: `a281d8c9be704ffc6d19acf180c3220ca8ff67f621e996b020d16013b5a0c9f7`. Later canonical edits require renewed source review.
- [note.tex](../../preparation/request-845/sources/note.tex): Complete self-contained note; Section 1 definitions and Fourier proof, Section 2 consequences, Section 3 Proposition 3 and converse, bibliography. SHA-256 `cdd87b34c27091c49f6ed30d41f97444b5b4a10f672912c196ac51bb6ac00c1d`.

The original source audit establishes its recorded judgment on the original draft. It does not approve this revised proposal. Only independent source review may rebind the audit; compilation establishes elaboration only, and eventual proof acceptance still needs the independent checker receipt and original credit.

原始来源审计仅建立对原始草稿的对应判断，不批准本次修订。审计只能在独立来源复核后重新绑定；编译只证明可编译，后续证明接收仍须独立检查器回执并保留原有署名。
