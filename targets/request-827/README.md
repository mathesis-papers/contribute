# Rectangular zero transversals, sharp thresholds and the two-row exception / 长方形零横截、尖锐阈值和两行例外

Status: **preparing**. The separate whole-source audit supports the preserved original draft. This checker compatibility revision awaits independent review and audit rebinding, actual pinned Lean elaboration, the closed-Prop check and protected maintainer admission. No proof receipt, completion or credit is issued.

状态：**准备中**。独立全文来源审计支持所保留的原始草稿；本次检查器兼容修订仍待独立复核和审计重新绑定、实际固定环境 Lean 编译、closed-Prop 检查及受保护的维护者准入。当前不接收此目标的固定证明提交，也未发放证明回执、完成状态或积分。

## Mathematics and value / 数学与价值

A rectangle-free binary m×n matrix with m<n has a zero in distinct columns for every row exactly when each row contains a zero. For 3≤m≤n, m+n is the least weight threshold guaranteeing such a transversal; the unrestricted and zero-diagonal maximum weights exist and agree, and every unrestricted extremizer admits a column permutation to zero diagonal. For 2<n, both two-row maxima equal n+1, but some extremizer has no zero transversal.

对 m<n 的无全 1 矩形二元矩阵，存在每行选一个零且列互异的零横截，当且仅当每行至少有一个零。对 3≤m≤n，保证该性质的最小权重阈值恰为 m+n；无约束与零对角线的最大权重均存在且相同，且每个无约束极值矩阵都可经列置换得到零对角线。对 2<n 的两行矩阵，两种最大值均为 n+1，但存在无零横截的极值矩阵。

Rectangular matrices have a different obstruction from square matrices: an all-one column no longer prevents selecting one zero in each row. The exact threshold and the two-row exception matter when transferring Zarankiewicz bounds to constrained incidence matrices.

长方形与方形的障碍不同：全 1 列不再妨碍逐行选取不同列中的零。精确阈值和两行例外决定了无约束 Zarankiewicz 极值能否转移到受约束关联矩阵。

## Proof contribution and credit / 证明贡献与署名

Prove the rectangular Hall criterion, its sharp m+n threshold, existence and equality of both extrema, and the universal column-permutation assertion; retain the counterexample showing that universal assertion fails at two rows.

证明长方形 Hall 判据、尖锐的 m+n 阈值、两种极值的存在与相等，以及对每个极值矩阵成立的列置换断言；同时保留两行情形否定该普遍断言的极值反例。

The written rectangular extension is Corollary 5 of Haobo Ma and Wenlin Zhang’s note. Max Alekseyev posed the square zero-diagonal conjecture in OEIS A191873; Hall’s theorem is the matching prerequisite. Existing square Lean results and their contributors retain credit.

书面长方形推广为 Haobo Ma 与 Wenlin Zhang 论文的推论 5。方形零对角线猜想由 Max Alekseyev 在 OEIS A191873 提出，匹配步骤使用 Hall 定理；保留已有方形 Lean 证明及贡献者署名。

## Preparation route / 准备路线

Editorial priority: `deep`. The rectangular row criterion and permutation statement for every extremal matrix go beyond the inspected square result. The theorem connects Hall's condition, attainment and sharp counterexamples for incidence matrices.

编辑建议：方形既有结果未给出长方形行判据和所有极值矩阵的置换结论；本目标把Hall接口与达到性、尖锐反例连接起来，便于关联矩阵使用。

Prerequisites: Hall matching, binary matrices, extremal counting and injection extension; Finite cardinalities, Boolean matrix counts, IsGreatest/IsLeast and permutations.

数学背景：Hall匹配；二元矩阵与极值计数；单射延拓为置换。Lean 背景：Finset基数与Hall；Bool矩阵计数；有限IsGreatest/IsLeast；Equiv.Perm。

Effort: A complete finite-combinatorial theorem with separate criterion, threshold, all-extremizer and two-row-exception clauses.

工作性质：有限组合全定理；判据、阈值、每个极值矩阵和两行反例是独立必需条款。

Recorded source proof inputs or construction reuse: None recorded in this cohort. These are editorial reuse routes; a complete equivalent proof may supply the same input. They add no CI or admission gate.

首个可核对步骤：先证明m<n时每行有零的Hall判据，再用全1行界和星形反例建立最小阈值，最后接有限最大值与列置换。

记录的依赖只是原文证明输入或构造方法的复用路线，不新增 CI 或准入条件；完整等价证明也可提供同一输入。阶段性引理不能代替整个目标。

## Participate / 参与

Discuss the mathematics on the [existing shared request #827](https://github.com/the-omega-institute/trureturing-requests/issues/827). While this candidate is preparing, source and preparation corrections belong in protected target maintenance. For a currently admitted proof entry, see [request #563](../request-563/Target.lean) or [request #97](../request-97/README.md).

请在[已有共享请求 #827](https://github.com/the-omega-institute/trureturing-requests/issues/827)讨论数学；准备阶段的来源与命题修订走受保护的目标维护流程。现有可接收证明的入口是 [#563](../request-563/Target.lean) 和 [#97](../request-97/README.md)。

After actual pinned CI and maintainer admission, follow the [fixed-target contribution instructions](../../CONTRIBUTING.md): prove this exact closed proposition in `proofs/request-827/Solution.lean`, with optional helpers under `proofs/request-827/Modules/`. Retain every quantified case, assumption and conclusion. Target, environment and accepted proof bytes keep their existing authority.

实际固定环境 CI 与维护者准入完成后，按[固定目标贡献步骤](../../CONTRIBUTING.md)，在 `proofs/request-827/Solution.lean` 证明此精确闭合命题；辅助模块可放在 `proofs/request-827/Modules/`。保留全部量词、假设、结论及边界情形。

## Exact inputs / 精确输入

- [Target.lean](Target.lean), SHA-256 `c37317190191e650f38b02a2038189c9dc6dab721dc41b353d38906c578ddd49`.
- [Current author-side proposal](../../preparation/request-827/proposal.json) and [compatibility change record](../../preparation/request-827/compatibility-revision.json). The [original proposal](../../preparation/request-827/history/checker-compatibility-original/proposal.json), [original Target](../../preparation/request-827/history/checker-compatibility-original/Target.lean) and [original independent audit](../../preparation/request-827/history/checker-compatibility-original/audit.json) are preserved byte-for-byte; the [current audit file](../../preparation/request-827/audit.json) still covers that original proposal and is stale for this revision.
- Canonical title/body SHA-256: `6dd944204764cb13a7d76644d3c1b6647b77dd92356835cdd3278acc21f41f2c`. Later canonical edits require renewed source review.
- [alekseyev-note.tex](../../preparation/request-827/sources/alekseyev-note.tex): v2, Section 4, Corollary 5 and complete proof; Section 1 zero-transversal definitions and square sharp threshold. SHA-256 `df793eb5bd3344a42fdbbd32a7f08d6c4042341d36ea5d249bc89b6ea915075f`.

The original source audit establishes its recorded judgment on the original draft. It does not approve this revised proposal. Only independent source review may rebind the audit; compilation establishes elaboration only, and eventual proof acceptance still needs the independent checker receipt and original credit.

原始来源审计仅建立对原始草稿的对应判断，不批准本次修订。审计只能在独立来源复核后重新绑定；编译只证明可编译，后续证明接收仍须独立检查器回执并保留原有署名。
