# Normalize the existing almost-flat shift theorem / 已有移位定理的精确归一化桥接

Status: **preparing**. The separate whole-source audit supports the preserved original draft. This checker compatibility revision awaits independent review and audit rebinding, actual pinned Lean elaboration, the closed-Prop check and protected maintainer admission. No proof receipt, completion or credit is issued.

状态：**准备中**。独立全文来源审计支持所保留的原始草稿；本次检查器兼容修订仍待独立复核和审计重新绑定、实际固定环境 Lean 编译、closed-Prop 检查及受保护的维护者准入。当前不接收此目标的固定证明提交，也未发放证明回执、完成状态或积分。

## Mathematics and value / 数学与价值

In every odd d≥3, if v has the specified almost-flat reflection coordinates and ψ=v/√L is a Weyl–Heisenberg SIC fiducial, then for each nonzero j, ⟨ψ,X⁻²ʲψ⟩=ψⱼ²/(√(d+1)|ψⱼ|²).

对每个奇数维 d≥3，若 v 满足指定的几乎平坦反射坐标条件，且 ψ=v/√L 是 Weyl–Heisenberg SIC fiducial，则每个非零 j 都满足 ⟨ψ,X⁻²ʲψ⟩=ψⱼ²/(√(d+1)|ψⱼ|²)。

The normalized quotient is the convention used to compare SIC phases; an unnormalized equation with a different first-coordinate phase can change the displayed sign.

归一化商式是比较 SIC 坐标相位所需的准确约定。若忽略首坐标相位、归一化因子或负偶数移位，显示出来的符号就可能错误。

## Proof contribution and credit / 证明贡献与署名

Reuse the inspected unnormalized theorem, prove ψⱼ is nonzero for j≠0, and carry the exact norm factor through the complex quotient. Preserve the negative even shift and the conjugate-linear-first convention.

复用已检查的非归一化定理，证明非零坐标 ψⱼ 不为零，并把准确的范数因子传入复数除法；保留首变量共轭线性和负偶数移位。

Bengtsson and Grassl posed the almost-flat SIC overlap conjecture in arXiv:2512.13201v1. The complete written proof and extensions used here are by Haobo Ma (Chrono AI) and Wenlin Zhang (NUS and Chrono AI), in their published version-2 note. Appleby–Dang–Fuchs supplied the quartic Fourier criterion; all existing Lean authors retain credit. These are formalization tasks for written results.

原始几乎平坦 SIC 重叠猜想由 Bengtsson 与 Grassl 在 arXiv:2512.13201v1 提出。这里采用 Haobo Ma（Chrono AI）与 Wenlin Zhang（NUS 与 Chrono AI）第二版论文中的完整书面证明及推广，并保留 Appleby–Dang–Fuchs 的四次 Fourier 判据和已有 Lean 作者署名。这些任务不宣称新的数学发现。

## Preparation route / 准备路线

Editorial priority: `start_here`. The inspected existing unnormalized shift theorem supplies the main result. This target adds the exact definition, phase, nonzero-coordinate and normalization bridges, and supplies request #845.

编辑建议：已审计的既有非归一化result供应主要数学结论；当前任务是把定义、相位、非零坐标及归一化分式准确接上，不应重复宣称证明新的SIC猜想。它供应845。

Prerequisites: Complex inner-product scaling and positive normalization; Reuse across definitions, finite overlap sums and complex division.

数学背景：复内积的标量缩放；正范数和非零坐标。Lean 背景：跨模块定义等价；矩阵重叠与有限和桥接；复数除法和正平方根。

Effort: A focused bridge to an existing theorem; its exact closed target still requires a proof, pinned elaboration and admission.

工作性质：定义与归一化桥接；主要供应定理已存在，但当前闭合命题仍需真正形式化、编译和准入。

Recorded source proof inputs or construction reuse: None recorded in this cohort. These are editorial reuse routes; a complete equivalent proof may supply the same input. They add no CI or admission gate.

首个可核对步骤：先证明草稿ansatz/overlap/normalization与既有定义等价，复用result，再证明ψ_j非零并完成归一化分式消去。

记录的依赖只是原文证明输入或构造方法的复用路线，不新增 CI 或准入条件；完整等价证明也可提供同一输入。阶段性引理不能代替整个目标。

## Participate / 参与

Discuss the mathematics on the [existing shared request #843](https://github.com/the-omega-institute/trureturing-requests/issues/843). While this candidate is preparing, source and preparation corrections belong in protected target maintenance. For a currently admitted proof entry, see [request #563](../request-563/Target.lean) or [request #97](../request-97/README.md).

请在[已有共享请求 #843](https://github.com/the-omega-institute/trureturing-requests/issues/843)讨论数学；准备阶段的来源与命题修订走受保护的目标维护流程。现有可接收证明的入口是 [#563](../request-563/Target.lean) 和 [#97](../request-97/README.md)。

After actual pinned CI and maintainer admission, follow the [fixed-target contribution instructions](../../CONTRIBUTING.md): prove this exact closed proposition in `proofs/request-843/Solution.lean`, with optional helpers under `proofs/request-843/Modules/`. Retain every quantified case, assumption and conclusion. Target, environment and accepted proof bytes keep their existing authority.

实际固定环境 CI 与维护者准入完成后，按[固定目标贡献步骤](../../CONTRIBUTING.md)，在 `proofs/request-843/Solution.lean` 证明此精确闭合命题；辅助模块可放在 `proofs/request-843/Modules/`。保留全部量词、假设、结论及边界情形。

## Exact inputs / 精确输入

- [Target.lean](Target.lean), SHA-256 `ffa73cb018838c1dcbfac135f62bb64d28829780535c67148a713756cd11f5bb`.
- [Current author-side proposal](../../preparation/request-843/proposal.json) and [compatibility change record](../../preparation/request-843/compatibility-revision.json). The [original proposal](../../preparation/request-843/history/checker-compatibility-original/proposal.json), [original Target](../../preparation/request-843/history/checker-compatibility-original/Target.lean) and [original independent audit](../../preparation/request-843/history/checker-compatibility-original/audit.json) are preserved byte-for-byte; the [current audit file](../../preparation/request-843/audit.json) still covers that original proposal and is stale for this revision.
- Canonical title/body SHA-256: `04db15178e6790d78a9b4fcd68bbbe429a324e8e4d81384b51611a32a0170c9e`. Later canonical edits require renewed source review.
- [note.tex](../../preparation/request-843/sources/note.tex): Complete self-contained note; Section 1 definitions and Fourier proof, Section 2 consequences, Section 3 Proposition 3 and converse, bibliography. SHA-256 `cdd87b34c27091c49f6ed30d41f97444b5b4a10f672912c196ac51bb6ac00c1d`.

The original source audit establishes its recorded judgment on the original draft. It does not approve this revised proposal. Only independent source review may rebind the audit; compilation establishes elaboration only, and eventual proof acceptance still needs the independent checker receipt and original credit.

原始来源审计仅建立对原始草稿的对应判断，不批准本次修订。审计只能在独立来源复核后重新绑定；编译只证明可编译，后续证明接收仍须独立检查器回执并保留原有署名。
