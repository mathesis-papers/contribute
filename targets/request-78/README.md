# A uniform four-unitary Gram gap / 四个酉矩阵的统一Gram距离下界

Status: **preparing**. The separate whole-source audit supports the preserved original draft. This checker compatibility revision awaits independent review and audit rebinding, actual pinned Lean elaboration, the closed-Prop check and protected maintainer admission. No proof receipt, completion or credit is issued.

状态：**准备中**。独立全文来源审计支持所保留的原始草稿；本次检查器兼容修订仍待独立复核和审计重新绑定、实际固定环境 Lean 编译、closed-Prop 检查及受保护的维护者准入。当前不接收此目标的固定证明提交，也未发放证明回执、完成状态或积分。

## Mathematics and value / 数学与价值

For every positive matrix size g and four complex g-by-g unitaries V₀,…,V₃, the normalized trace correlation matrix differs by at least 1/144 in some entry from the fixed rational rank-two matrix C=BB*. The four rows of B are (1,0), (0,1), (3/5,4/5), and (3/5,4i/5).

对每个正整数 g 和四个 g 阶复酉矩阵，其归一化迹相关矩阵至少有一个元素与固定矩阵 C=BB* 相差 1/144。B 的四行明确为 (1,0)、(0,1)、(3/5,4/5)、(3/5,4i/5)。

A positive distance uniform in bath dimension turns an exact algebraic obstruction into a closure obstruction. This is the quantitative input to the four-level thermal-output separation and its extensions.

与浴空间维数无关的正距离，把精确实现的不可能性加强为闭包中的不可能性，是四能级热操作迹范数分离及其推广的定量输入。

## Proof contribution and credit / 证明贡献与署名

Formalize normalized Hilbert–Schmidt residual estimates for both row relations, use unitarity to bound the Hermitian and skew-Hermitian parts of V₀V₁*, and derive 1≤12√δ. Preserve the rational constant for all g≥1.

需要形式化两个行关系的归一化 Hilbert–Schmidt 残差估计，再利用酉性分别控制 V₀V₁* 的 Hermitian 与斜 Hermitian 部分，推出 1≤12√δ，准确保留所有正维数下的有理常数。

The rational quantitative lemma is written by Haobo Ma (Chrono AI) and Wenlin Zhang (NUS and Chrono AI). Preserve the manuscript chronology: Kümmerer, Dykema–Juschenko, Haagerup–Musat, and the distinct Maestro qutrit separation. No new proof or novelty claim is made here.

该有理定量引理由 Haobo Ma（Chrono AI）与 Wenlin Zhang（NUS 与 Chrono AI）书面证明。必须保留原文对 Kümmerer、Dykema–Juschenko、Haagerup–Musat 的先行结果，以及 Maestro 不同的三能级分离的署名。

## Preparation route / 准备路线

Editorial priority: `deep`. The dimension-independent 1/144 gap is the source's quantitative input from exact obstruction to closure separation. This target isolates that lemma without adding the later thermal-model consequences.

编辑建议：与维数无关的1/144界是原文从精确不可实现走向闭包分离的关键输入；本批没有把后续热模型一并塞入此目标。

Prerequisites: Normalized Hilbert–Schmidt norms, operator-norm estimates and residual expansions; Finite complex matrices, conjugate transpose, triangle inequalities and real square roots.

数学背景：矩阵trace范数与算子范数；残差平方展开；统一定量不等式。Lean 背景：有限矩阵与conjTranspose；范数不等式；实数平方根和有界有限最大值。

Effort: A focused written argument with substantial matrix-norm foundations and exact constant control; every positive matrix size g remains included.

工作性质：书面论证集中，形式化难点在矩阵范数基础与常数控制；覆盖所有g≥1。

Recorded source proof inputs or construction reuse: None recorded in this cohort. These are editorial reuse routes; a complete equivalent proof may supply the same input. They add no CI or admission gate.

首个可核对步骤：先定义并证明归一化Hilbert–Schmidt范数的乘法估计，再控制两个行关系残差和X的Hermitian/反Hermitian部分。

记录的依赖只是原文证明输入或构造方法的复用路线，不新增 CI 或准入条件；完整等价证明也可提供同一输入。阶段性引理不能代替整个目标。

## Participate / 参与

Discuss the mathematics on the [existing shared request #78](https://github.com/the-omega-institute/trureturing-requests/issues/78). While this candidate is preparing, source and preparation corrections belong in protected target maintenance. For a currently admitted proof entry, see [request #563](../request-563/Target.lean) or [request #97](../request-97/README.md).

请在[已有共享请求 #78](https://github.com/the-omega-institute/trureturing-requests/issues/78)讨论数学；准备阶段的来源与命题修订走受保护的目标维护流程。现有可接收证明的入口是 [#563](../request-563/Target.lean) 和 [#97](../request-97/README.md)。

After actual pinned CI and maintainer admission, follow the [fixed-target contribution instructions](../../CONTRIBUTING.md): prove this exact closed proposition in `proofs/request-78/Solution.lean`, with optional helpers under `proofs/request-78/Modules/`. Retain every quantified case, assumption and conclusion. Target, environment and accepted proof bytes keep their existing authority.

实际固定环境 CI 与维护者准入完成后，按[固定目标贡献步骤](../../CONTRIBUTING.md)，在 `proofs/request-78/Solution.lean` 证明此精确闭合命题；辅助模块可放在 `proofs/request-78/Modules/`。保留全部量词、假设、结论及边界情形。

## Exact inputs / 精确输入

- [Target.lean](Target.lean), SHA-256 `08a7a8e0c7c7a18a4eb84c00382514656c43885446c496b6fbdfc06889ff11d1`.
- [Current author-side proposal](../../preparation/request-78/proposal.json) and [compatibility change record](../../preparation/request-78/compatibility-revision.json). The [original proposal](../../preparation/request-78/history/checker-compatibility-original/proposal.json), [original Target](../../preparation/request-78/history/checker-compatibility-original/Target.lean) and [original independent audit](../../preparation/request-78/history/checker-compatibility-original/audit.json) are preserved byte-for-byte; the [current audit file](../../preparation/request-78/audit.json) still covers that original proposal and is stale for this revision.
- Canonical title/body SHA-256: `124742de3e14f9f6a0608c9a21f78f201d5236c74e2ca4572b4cd2d74c2e9080`. Later canonical edits require renewed source review.
- [note.tex](../../preparation/request-78/sources/note.tex): Section 2 equations data/relations; Section 3 Lemma 3 (lem:gap), full proof. SHA-256 `a75a969942783e179aa577e4f2b5e102dbb8931db2b5cb9d1caf1109069bf508`.

The original source audit establishes its recorded judgment on the original draft. It does not approve this revised proposal. Only independent source review may rebind the audit; compilation establishes elaboration only, and eventual proof acceptance still needs the independent checker receipt and original credit.

原始来源审计仅建立对原始草稿的对应判断，不批准本次修订。审计只能在独立来源复核后重新绑定；编译只证明可编译，后续证明接收仍须独立检查器回执并保留原有署名。
