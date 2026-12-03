# A uniform four-unitary Gram gap / 四个酉矩阵的统一Gram距离下界

Status: **ready** in this registry. The [independent source audit](../../preparation/request-78/audit.json) supports this exact revised proposal. [Pinned CI 46297142980](https://github.com/mathesis-papers/contribute/actions/runs/46297142980) elaborated the unchanged target and passed the closed-Prop guard; its [original evidence](../../preparation/target-elaboration-46297142980/README.md) is preserved here. Readiness takes effect through the protected maintainer merge; use the default branch for a proof PR. Target preparation grants no proof receipt, completion or credit.

状态：本注册表中为**可参与证明**。独立来源审计已绑定此修订的精确提案，固定环境 CI 已实际编译未改动的命题并通过 closed-Prop 检查，原始证据已永久保留。准入经受保护的维护者合并生效；提交证明时以默认分支为准。目标准备本身不产生证明回执、完成状态或积分。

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

1. [Fork the repository](https://github.com/the-omega-institute/mathesis-contribute/fork)
   from current `main`. Read [Target.lean](Target.lean), the linked source and
   current source audit, and check that no accepted `proofs/request-78/Solution.lean` exists on `main`.
2. Write the full proof in **`proofs/request-78/Solution.lean`**, yourself or with
   your own AI. Start with the declaration below. Optional helpers belong only
   in `proofs/request-78/Modules/**/*.lean`; keep the target and environment fixed.
3. Open one proof-only PR to **`the-omega-institute/mathesis-contribute:main`**
   with the two-line body below. Local Lean is optional. Read the **Mathesis
   contribution** CI result and push corrections to the same PR.

```lean
import Target

theorem wishpool_solution : wishpool_target_prop := by
  -- Write the complete proof here.
```

Copy this PR body:

```text
Shared request: https://github.com/the-omega-institute/trureturing-requests/issues/78
Target: request-78
```

流程：fork 当前 `main` → 只编写上述 `Solution.lean` 及可选辅助模块 →
向 **`the-omega-institute/mathesis-contribute:main`** 提交 PR，复制上面的两行正文。
欢迎使用自己的 AI；无需本地安装 Lean。CI 独立检查完整固定命题的证明，
根据实际日志修改并推送到同一个 PR。详见[贡献指南](../../CONTRIBUTING.md)。

You may ask questions, share a proof plan or use `/claim` in
[shared request #78](https://github.com/the-omega-institute/trureturing-requests/issues/78).
Coordination is optional; CI does not require a claim. 共享请求可用于提问、讨论和
自愿认领；无需先认领即可提交证明。

## Exact inputs / 精确输入

- [Target.lean](Target.lean), SHA-256 `08a7a8e0c7c7a18a4eb84c00382514656c43885446c496b6fbdfc06889ff11d1`.
- [Current author-side proposal](../../preparation/request-78/proposal.json) and [compatibility change record](../../preparation/request-78/compatibility-revision.json). The [original proposal](../../preparation/request-78/history/checker-compatibility-original/proposal.json), [original Target](../../preparation/request-78/history/checker-compatibility-original/Target.lean) and [original independent audit](../../preparation/request-78/history/checker-compatibility-original/audit.json) are preserved byte-for-byte; the [current audit file](../../preparation/request-78/audit.json) now binds the exact revised proposal digest and records its independent whole-source and compatibility-delta review.
- Canonical title/body SHA-256: `124742de3e14f9f6a0608c9a21f78f201d5236c74e2ca4572b4cd2d74c2e9080`. Later canonical edits require renewed source review.
- [note.tex](../../preparation/request-78/sources/note.tex): Section 2 equations data/relations; Section 3 Lemma 3 (lem:gap), full proof. SHA-256 `a75a969942783e179aa577e4f2b5e102dbb8931db2b5cb9d1caf1109069bf508`.

The preparation proposal and its original history retain their recorded drafting status. The separate current audit supplies source correspondence for the exact revised proposal; the linked original CI evidence supplies elaboration of these target bytes. Protected owner admission remains the authority for readiness, and eventual proof acceptance still needs the independent checker receipt and original credit.

准备提案及其原始历史保留当时的草稿状态记录。当前独立审计给出此修订提案的来源对应判断，所链接的原始 CI 证据证明这些命题字节已经实际编译。可参与状态仍由受保护的维护者准入决定；后续证明接收仍须独立检查器回执并保留原有署名。
