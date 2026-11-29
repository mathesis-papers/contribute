# Sharp sequential-projection extrema at every finite length / 顺序投影指针的全长度尖锐极值

Status: **preparing**. The separate whole-source audit supports the preserved original draft. This checker compatibility revision awaits independent review and audit rebinding, actual pinned Lean elaboration, the closed-Prop check and protected maintainer admission. No proof receipt, completion or credit is issued.

状态：**准备中**。独立全文来源审计支持所保留的原始草稿；本次检查器兼容修订仍待独立复核和审计重新绑定、实际固定环境 Lean 编译、closed-Prop 检查及受保护的维护者准入。当前不接收此目标的固定证明提交，也未发放证明回执、完成状态或积分。

## Mathematics and value / 数学与价值

For every positive length n, every finite positive dimension and every density state, the right-nested Jordan expectation of n orthogonal projections lies in [−cₙ,1]. Both endpoints are attained; the minimum is attained in dimension n by real codimension-one projections and a pure state. The constants increase strictly to 1/3, have the three listed rational values and gap asymptotic 16/(27n). The uniform infimum is −1/3 and is never attained at finite length.

对每个正长度 n、有限正维数及密度矩阵，n 个正交投影的右嵌套 Jordan 期望落在 [−cₙ,1]。上下端点都可达到，且下端点由 n 维实余维一投影及纯态达到。常数严格增加至 1/3，具有所列三个有理数值，且差为 16/(27n) 的渐近等价；全局下确界 −1/3 在有限长度从不达到。

This replaces the refuted all-length −1/8 conjecture with its exact finite-length answer, and explains why symmetrized pointer products remain separated from ordered weak values approaching −1.

该结果把已被反驳的全长度 −1/8 猜想替换为每个有限长度的准确答案，并说明对称化指针乘积为何与能够逼近 −1 的有序弱值相隔。

## Proof contribution and credit / 证明贡献与署名

Prove the one-step spectral quadratic bound, iterate it for mixed states, build the real codimension-one extremizer at every length, and justify both the increasing-limit and reciprocal-increment asymptotic passages.

需要证明单步谱二次式界并推广到混态，构造每个长度的实余维一达到例，再完整证明单调极限及倒数增量的渐近推导。

Abbott, Silva, Wechs, Brunner and Branciard posed the pointer-product conjecture. The spectral recursion, invariant interval and asymptotic rate are credited in the note to Sun–Luo–Ye, with the Jordan-product estimate attributed to Strang. Haobo Ma (Chrono AI) and Wenlin Zhang (NUS and Chrono AI) give this complete pointer adaptation, finite-length construction and corollaries. Existing fixed-witness Lean credit is preserved.

指针乘积猜想由 Abbott、Silva、Wechs、Brunner 与 Branciard 提出。论文把谱递推、不变区间和渐近速率归于 Sun–Luo–Ye，并把 Jordan 乘积估计归于 Strang。Haobo Ma（Chrono AI）与 Wenlin Zhang（NUS 与 Chrono AI）给出完整的指针问题改写、各有限长度的达到构造及推论；已有固定反例 Lean 代码的署名保留。

## Preparation route / 准备路线

Editorial priority: `deep`. This supplies request #275's all-state projection interval and actual endpoint witnesses. It also retains all-length real-projection attainment, strict increase, the scalar limit and asymptotics, beyond a three-projection counterexample.

编辑建议：为275供应全部密度态区间和真实端点；其自身还包含全长度实投影构造、严格递增常数、极限和渐近，不能按单个三投影反例安排工作。

Prerequisites: Jordan nesting, PSD spectral bounds, mixed states and real projection constructions; Finite-dimensional trace inequalities, recursive matrices, limits and asymptotics.

数学背景：Jordan嵌套与PSD谱界；混合态界和实投影构造；标量递推极限与渐近。Lean 背景：有限维Hermitian/PSD序与trace；纯态和投影见证；递归矩阵表达式；Filter/Tendsto与渐近。

Effort: A larger complete dependency chain: finite-length bounds, attainment and the limiting arguments all remain required.

工作性质：本批较大的完整定理；有限长度界、达到性和极限依赖链均不可省略。

Recorded source proof inputs or construction reuse: None recorded in this cohort. These are editorial reuse routes; a complete equivalent proof may supply the same input. They add no CI or admission gate.

首个可核对步骤：先证明一步谱二次界并迭代到所有密度态，再构造每个长度的实余维1极小见证，最后分开核对标量极限与渐近。

记录的依赖只是原文证明输入或构造方法的复用路线，不新增 CI 或准入条件；完整等价证明也可提供同一输入。阶段性引理不能代替整个目标。

## Participate / 参与

Discuss the mathematics on the [existing shared request #274](https://github.com/the-omega-institute/trureturing-requests/issues/274). While this candidate is preparing, source and preparation corrections belong in protected target maintenance. For a currently admitted proof entry, see [request #563](../request-563/Target.lean) or [request #97](../request-97/README.md).

请在[已有共享请求 #274](https://github.com/the-omega-institute/trureturing-requests/issues/274)讨论数学；准备阶段的来源与命题修订走受保护的目标维护流程。现有可接收证明的入口是 [#563](../request-563/Target.lean) 和 [#97](../request-97/README.md)。

After actual pinned CI and maintainer admission, follow the [fixed-target contribution instructions](../../CONTRIBUTING.md): prove this exact closed proposition in `proofs/request-274/Solution.lean`, with optional helpers under `proofs/request-274/Modules/`. Retain every quantified case, assumption and conclusion. Target, environment and accepted proof bytes keep their existing authority.

实际固定环境 CI 与维护者准入完成后，按[固定目标贡献步骤](../../CONTRIBUTING.md)，在 `proofs/request-274/Solution.lean` 证明此精确闭合命题；辅助模块可放在 `proofs/request-274/Modules/`。保留全部量词、假设、结论及边界情形。

## Exact inputs / 精确输入

- [Target.lean](Target.lean), SHA-256 `44eefe75ac8a5daa2b08aedd5d3f51b7810df316fb93d470683fed1f2e8ab012`.
- [Current author-side proposal](../../preparation/request-274/proposal.json) and [compatibility change record](../../preparation/request-274/compatibility-revision.json). The [original proposal](../../preparation/request-274/history/checker-compatibility-original/proposal.json), [original Target](../../preparation/request-274/history/checker-compatibility-original/Target.lean) and [original independent audit](../../preparation/request-274/history/checker-compatibility-original/audit.json) are preserved byte-for-byte; the [current audit file](../../preparation/request-274/audit.json) still covers that original proposal and is stale for this revision.
- Canonical title/body SHA-256: `9ac25bc6f10b2e3f919a56fc061b74f84ff0d914228a1ac972bad31ed7537929`. Later canonical edits require renewed source review.
- [note.tex](../../preparation/request-274/sources/note.tex): Complete Section 1 definitions and Section 2 Theorem 1/proof; Corollary 2 and spectral-threshold proof. SHA-256 `be88abca77659a879bca77ea54205614f48708a4c754b7811c9a092fa5045c31`.

The original source audit establishes its recorded judgment on the original draft. It does not approve this revised proposal. Only independent source review may rebind the audit; compilation establishes elaboration only, and eventual proof acceptance still needs the independent checker receipt and original credit.

原始来源审计仅建立对原始草稿的对应判断，不批准本次修订。审计只能在独立来源复核后重新绑定；编译只证明可编译，后续证明接收仍须独立检查器回执并保留原有署名。
