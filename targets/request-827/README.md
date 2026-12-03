# Rectangular zero transversals, sharp thresholds and the two-row exception / 长方形零横截、尖锐阈值和两行例外

Status: **ready** in this registry. The [independent source audit](../../preparation/request-827/audit.json) supports this exact revised proposal. [Pinned CI 46297142980](https://github.com/mathesis-papers/contribute/actions/runs/46297142980) elaborated the unchanged target and passed the closed-Prop guard; its [original evidence](../../preparation/target-elaboration-46297142980/README.md) is preserved here. Readiness takes effect through the protected maintainer merge; use the default branch for a proof PR. Target preparation grants no proof receipt, completion or credit.

状态：本注册表中为**可参与证明**。独立来源审计已绑定此修订的精确提案，固定环境 CI 已实际编译未改动的命题并通过 closed-Prop 检查，原始证据已永久保留。准入经受保护的维护者合并生效；提交证明时以默认分支为准。目标准备本身不产生证明回执、完成状态或积分。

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

1. [Fork the repository](https://github.com/the-omega-institute/mathesis-contribute/fork)
   from current `main`. Read [Target.lean](Target.lean), the linked source and
   current source audit, and check that no accepted `proofs/request-827/Solution.lean` exists on `main`.
2. Write the full proof in **`proofs/request-827/Solution.lean`**, yourself or with
   your own AI. Start with the declaration below. Optional helpers belong only
   in `proofs/request-827/Modules/**/*.lean`; keep the target and environment fixed.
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
Shared request: https://github.com/the-omega-institute/trureturing-requests/issues/827
Target: request-827
```

流程：fork 当前 `main` → 只编写上述 `Solution.lean` 及可选辅助模块 →
向 **`the-omega-institute/mathesis-contribute:main`** 提交 PR，复制上面的两行正文。
欢迎使用自己的 AI；无需本地安装 Lean。CI 独立检查完整固定命题的证明，
根据实际日志修改并推送到同一个 PR。详见[贡献指南](../../CONTRIBUTING.md)。

You may ask questions, share a proof plan or use `/claim` in
[shared request #827](https://github.com/the-omega-institute/trureturing-requests/issues/827).
Coordination is optional; CI does not require a claim. 共享请求可用于提问、讨论和
自愿认领；无需先认领即可提交证明。

## Exact inputs / 精确输入

- [Target.lean](Target.lean), SHA-256 `c37317190191e650f38b02a2038189c9dc6dab721dc41b353d38906c578ddd49`.
- [Current author-side proposal](../../preparation/request-827/proposal.json) and [compatibility change record](../../preparation/request-827/compatibility-revision.json). The [original proposal](../../preparation/request-827/history/checker-compatibility-original/proposal.json), [original Target](../../preparation/request-827/history/checker-compatibility-original/Target.lean) and [original independent audit](../../preparation/request-827/history/checker-compatibility-original/audit.json) are preserved byte-for-byte; the [current audit file](../../preparation/request-827/audit.json) now binds the exact revised proposal digest and records its independent whole-source and compatibility-delta review.
- Canonical title/body SHA-256: `6dd944204764cb13a7d76644d3c1b6647b77dd92356835cdd3278acc21f41f2c`. Later canonical edits require renewed source review.
- [alekseyev-note.tex](../../preparation/request-827/sources/alekseyev-note.tex): v2, Section 4, Corollary 5 and complete proof; Section 1 zero-transversal definitions and square sharp threshold. SHA-256 `df793eb5bd3344a42fdbbd32a7f08d6c4042341d36ea5d249bc89b6ea915075f`.

The preparation proposal and its original history retain their recorded drafting status. The separate current audit supplies source correspondence for the exact revised proposal; the linked original CI evidence supplies elaboration of these target bytes. Protected owner admission remains the authority for readiness, and eventual proof acceptance still needs the independent checker receipt and original credit.

准备提案及其原始历史保留当时的草稿状态记录。当前独立审计给出此修订提案的来源对应判断，所链接的原始 CI 证据证明这些命题字节已经实际编译。可参与状态仍由受保护的维护者准入决定；后续证明接收仍须独立检查器回执并保留原有署名。
