# Mean-square stability from intensity errors / 强度误差到均方相位误差的稳定性

Status: **preparing**. The separate whole-source audit supports the preserved original draft. This checker compatibility revision awaits independent review and audit rebinding, actual pinned Lean elaboration, the closed-Prop check and protected maintainer admission. No proof receipt, completion or credit is issued.

状态：**准备中**。独立全文来源审计支持所保留的原始草稿；本次检查器兼容修订仍待独立复核和审计重新绑定、实际固定环境 Lean 编译、closed-Prop 检查及受保护的维护者准入。当前不接收此目标的固定证明提交，也未发放证明回执、完成状态或积分。

## Mathematics and value / 数学与价值

For odd d≥3 under the same almost-flat reflection ansatz, if every nonzero-shift Weyl intensity error satisfies |Eₐ(b)|≤ε, then (d−1)⁻¹Σₖ≠₀|Aₖ−Cvₖ²|²≤(1+2C)ε, without a SIC assumption.

对奇数 d≥3，在同样的几乎平坦反射条件下，若所有非零移位的 Weyl 模方误差满足 |Eₐ(b)|≤ε，则 (d−1)⁻¹Σₖ≠₀|Aₖ−Cvₖ²|²≤(1+2C)ε；不假设 SIC。

Approximate overlap intensities give an explicit bound on the average phase-equation defect. This yields a quantitative validation tool for candidate vectors that are not exact SICs.

近似的重叠模方条件可以明确控制相位方程的平均误差，因此能用于检验并非精确 SIC 的候选向量。

## Proof contribution and credit / 证明贡献与署名

Use the exact error identity, bound |P| and |Q| each by (d−1)ε using |cos|≤1, and divide by the strictly positive d−1. Keep the stated dimension factor and ε=0 endpoint.

从准确的误差恒等式出发，利用 |cos|≤1 分别证明 |P|、|Q|≤(d−1)ε，再除以严格为正的 d−1。保留原有维数因子和 ε=0 边界。

Bengtsson and Grassl posed the almost-flat SIC overlap conjecture in arXiv:2512.13201v1. The complete written proof and extensions used here are by Haobo Ma (Chrono AI) and Wenlin Zhang (NUS and Chrono AI), in their published version-2 note. Appleby–Dang–Fuchs supplied the quartic Fourier criterion; all existing Lean authors retain credit. These are formalization tasks for written results.

原始几乎平坦 SIC 重叠猜想由 Bengtsson 与 Grassl 在 arXiv:2512.13201v1 提出。这里采用 Haobo Ma（Chrono AI）与 Wenlin Zhang（NUS 与 Chrono AI）第二版论文中的完整书面证明及推广，并保留 Appleby–Dang–Fuchs 的四次 Fourier 判据和已有 Lean 作者署名。这些任务不宣称新的数学发现。

## Preparation route / 准备路线

Editorial priority: `next`. Once request #848's exact identity is available, two finite-sum absolute-value bounds and normalization give mean-square stability. This isolates a useful quantitative follow-on from the full Fourier argument.

编辑建议：848的精确恒等式完成后，剩余核心是两个有限和的绝对值界、cos≤1和除以d−1；适合安排为同一来源中较集中的后续贡献。

Prerequisites: Finite-sum triangle inequalities, cosine bounds and positive denominators; Lean absolute sums, real inequalities and division by a positive number.

数学背景：有限和三角不等式；余弦绝对值界；正分母与误差界。Lean 背景：Finset.sum_le_sum/abs_sum；实数不等式和非空索引；正数除法保持不等式。

Effort: A finite estimate with an exact-identity prerequisite; retain the factor 1+2C and the zero-error boundary.

工作性质：依赖精确供应恒等式的有限估计；必须保留1+2C和ε=0，不重新承担整个Fourier恒等式。

Recorded source proof inputs or construction reuse: #848. These are editorial reuse routes; a complete equivalent proof may supply the same input. They add no CI or admission gate.

首个可核对步骤：复用848的恒等式，分别证明|P|、|Q|≤(d−1)ε，再说明ε≥0及d−1>0并作精确归一化。

记录的依赖只是原文证明输入或构造方法的复用路线，不新增 CI 或准入条件；完整等价证明也可提供同一输入。阶段性引理不能代替整个目标。

## Participate / 参与

Discuss the mathematics on the [existing shared request #849](https://github.com/the-omega-institute/trureturing-requests/issues/849). While this candidate is preparing, source and preparation corrections belong in protected target maintenance. For a currently admitted proof entry, see [request #563](../request-563/Target.lean) or [request #97](../request-97/README.md).

请在[已有共享请求 #849](https://github.com/the-omega-institute/trureturing-requests/issues/849)讨论数学；准备阶段的来源与命题修订走受保护的目标维护流程。现有可接收证明的入口是 [#563](../request-563/Target.lean) 和 [#97](../request-97/README.md)。

After actual pinned CI and maintainer admission, follow the [fixed-target contribution instructions](../../CONTRIBUTING.md): prove this exact closed proposition in `proofs/request-849/Solution.lean`, with optional helpers under `proofs/request-849/Modules/`. Retain every quantified case, assumption and conclusion. Target, environment and accepted proof bytes keep their existing authority.

实际固定环境 CI 与维护者准入完成后，按[固定目标贡献步骤](../../CONTRIBUTING.md)，在 `proofs/request-849/Solution.lean` 证明此精确闭合命题；辅助模块可放在 `proofs/request-849/Modules/`。保留全部量词、假设、结论及边界情形。

## Exact inputs / 精确输入

- [Target.lean](Target.lean), SHA-256 `b9d92303317f8e68c8318b5fc3b87fb077242b94a53ccc8a3130b2ca0564702c`.
- [Current author-side proposal](../../preparation/request-849/proposal.json) and [compatibility change record](../../preparation/request-849/compatibility-revision.json). The [original proposal](../../preparation/request-849/history/checker-compatibility-original/proposal.json), [original Target](../../preparation/request-849/history/checker-compatibility-original/Target.lean) and [original independent audit](../../preparation/request-849/history/checker-compatibility-original/audit.json) are preserved byte-for-byte; the [current audit file](../../preparation/request-849/audit.json) still covers that original proposal and is stale for this revision.
- Canonical title/body SHA-256: `c224fe8e784dedb40ae985d8011f992bad0e6f362d96ce2c0412294837578357`. Later canonical edits require renewed source review.
- [note.tex](../../preparation/request-849/sources/note.tex): Complete self-contained note; Section 1 definitions and Fourier proof, Section 2 consequences, Section 3 Proposition 3 and converse, bibliography. SHA-256 `cdd87b34c27091c49f6ed30d41f97444b5b4a10f672912c196ac51bb6ac00c1d`.

The original source audit establishes its recorded judgment on the original draft. It does not approve this revised proposal. Only independent source review may rebind the audit; compilation establishes elaboration only, and eventual proof acceptance still needs the independent checker receipt and original credit.

原始来源审计仅建立对原始草稿的对应判断，不批准本次修订。审计只能在独立来源复核后重新绑定；编译只证明可编译，后续证明接收仍须独立检查器回执并保留原有署名。
