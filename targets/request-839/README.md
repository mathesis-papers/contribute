# A quantitative Cayley-neighborhood constraint for finite groups / 任意有限群的Cayley邻域定量约束

Status: **ready** in this registry. The [independent source audit](../../preparation/request-839/audit.json) supports this exact revised proposal. [Pinned CI 46297142980](https://github.com/mathesis-papers/contribute/actions/runs/46297142980) elaborated the unchanged target and passed the closed-Prop guard; its [original evidence](../../preparation/target-elaboration-46297142980/README.md) is preserved here. Readiness takes effect through the protected maintainer merge; use the default branch for a proof PR. Target preparation grants no proof receipt, completion or credit.

状态：本注册表中为**可参与证明**。独立来源审计已绑定此修订的精确提案，固定环境 CI 已实际编译未改动的命题并通过 closed-Prop 检查，原始证据已永久保留。准入经受保护的维护者合并生效；提交证明时以默认分支为准。目标准备本身不产生证明回执、完成状态或积分。

## Mathematics and value / 数学与价值

For any inverse-closed identity-free connection set S in a finite group, let r≥1 be its size and c the unordered edge count in the identity neighborhood. Some nonnegative integer x satisfies x+1≤256(r²−2c)/r and 0≤2c−r(r−1)+rx≤4x². The assertion includes nonabelian groups and retains the exact doubled expression when rx is odd.

设有限群中的连接集 S 不含单位元且对取逆封闭，r≥1 为其大小，c 为单位元开邻域中的无向边数。存在非负整数 x，使 x+1≤256(r²−2c)/r，且 0≤2c−r(r−1)+rx≤4x²。结论包含非交换群，并在 rx 为奇数时保留精确的二倍计数表达式。

Local vertex/triangle counts alone need not come from a Cayley graph. This inequality is a necessary constraint obtained from approximate closure under multiplication and extends the earlier abelian estimate without imposing an unjustified parity condition.

局部顶点数与三角形数未必能由 Cayley 图实现。该必要约束从乘法的近似封闭性推出，将已有交换群估计推广到任意有限群，并避免引入不成立的偶性条件。

## Proof contribution and credit / 证明贡献与署名

Formalize near-subgroup stability, the ordered-pair count and inclusion-exclusion error bounds, then handle x=0 separately. Reuse the existing oriented-neighborhood viewpoint, while keeping arbitrary finite groups throughout the quantitative argument.

形式化近子群稳定性、有序对计数及容斥误差界，再单独处理 x=0 的边界；可复用邻域有向边的观点，但整个定量证明必须保持任意有限群的范围。

The nonabelian quantitative extension is Corollary 4 of Haobo Ma and Wenlin Zhang’s note; Sheffield and Xi’s Theorem 4 and near-subgroup question are its source context. Ben-Or, Coppersmith, Luby and Rubinfeld supply related distribution-stability antecedents. Existing abelian-conjecture refutation code retains its original credit.

非交换定量推广是 Haobo Ma 与 Wenlin Zhang 论文的推论 4，源背景为 Sheffield 与 Xi 的定理 4 和近子群问题。Ben-Or、Coppersmith、Luby、Rubinfeld 有相关分布稳定性先行工作；保留已有交换群猜想反驳代码的原署名。

## Preparation route / 准备路线

Editorial priority: `deep`. An arbitrary-group near-closure theorem and inclusion-exclusion supply a quantitative constraint on local Cayley realizations. The inspected abelian (5,5) refutation cannot replace the uniform bound 256.

编辑建议：任意群的近闭包命题和容斥计数共同供应局部图实现的必要约束；已有(5,5)交换群反驳不能代替统一256界。

Prerequisites: Finite-group translations, symmetric differences and approximate-subgroup stability; Bijections for finite set counts, real error bounds and exact integer quadratic inequalities.

数学背景：有限群平移与对称差；近子群稳定性；容斥与精确二倍计数。Lean 背景：有限群Set计数；平移双射；实数误差界与整数二次不等式。

Effort: A quantitative argument with a substantial stability lemma; retain noncommutative groups, the x=0 boundary and the doubled expression for odd r·x.

工作性质：依赖较深稳定性引理的完整定量论证；必须保留非交换范围和奇数rx的二倍表达式。

Recorded source proof inputs or construction reuse: None recorded in this cohort. These are editorial reuse routes; a complete equivalent proof may supply the same input. They add no CI or admission gate.

首个可核对步骤：先做有向邻域边与乘积计数双射，再证明同文近子群稳定性，最后完成alpha/beta容斥误差及x=0端点。

记录的依赖只是原文证明输入或构造方法的复用路线，不新增 CI 或准入条件；完整等价证明也可提供同一输入。阶段性引理不能代替整个目标。

## Participate / 参与

1. [Fork the repository](https://github.com/the-omega-institute/mathesis-contribute/fork)
   from current `main`. Read [Target.lean](Target.lean), the linked source and
   current source audit, and check that no accepted `proofs/request-839/Solution.lean` exists on `main`.
2. Write the full proof in **`proofs/request-839/Solution.lean`**, yourself or with
   your own AI. Start with the declaration below. Optional helpers belong only
   in `proofs/request-839/Modules/**/*.lean`; keep the target and environment fixed.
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
Shared request: https://github.com/the-omega-institute/trureturing-requests/issues/839
Target: request-839
```

流程：fork 当前 `main` → 只编写上述 `Solution.lean` 及可选辅助模块 →
向 **`the-omega-institute/mathesis-contribute:main`** 提交 PR，复制上面的两行正文。
欢迎使用自己的 AI；无需本地安装 Lean。CI 独立检查完整固定命题的证明，
根据实际日志修改并推送到同一个 PR。详见[贡献指南](../../CONTRIBUTING.md)。

You may ask questions, share a proof plan or use `/claim` in
[shared request #839](https://github.com/the-omega-institute/trureturing-requests/issues/839).
Coordination is optional; CI does not require a claim. 共享请求可用于提问、讨论和
自愿认领；无需先认领即可提交证明。

## Exact inputs / 精确输入

- [Target.lean](Target.lean), SHA-256 `157d3e2708b0f965c1db1298cdba01d68921e24e85ee7a2ddc22dcd2d8f460a7`.
- [Current author-side proposal](../../preparation/request-839/proposal.json) and [compatibility change record](../../preparation/request-839/compatibility-revision.json). The [original proposal](../../preparation/request-839/history/checker-compatibility-original/proposal.json), [original Target](../../preparation/request-839/history/checker-compatibility-original/Target.lean) and [original independent audit](../../preparation/request-839/history/checker-compatibility-original/audit.json) are preserved byte-for-byte; the [current audit file](../../preparation/request-839/audit.json) now binds the exact revised proposal digest and records its independent whole-source and compatibility-delta review.
- Canonical title/body SHA-256: `68b4eb103d402d74be1b2f5dae8cbaf8432d6fad70380eff0de1a0b56e70f3de`. Later canonical edits require renewed source review.
- [sheffield-note.tex](../../preparation/request-839/sources/sheffield-note.tex): v2, Section 4, Corollary 4 and full proof; Proposition 3 near-subgroup lemma and the oriented-edge/product-one correspondence in Section 3. SHA-256 `447b6dce8a28eb0927a18353665d4b1322aa88cb195e9f4de3f70fc205e7eeb8`.

The preparation proposal and its original history retain their recorded drafting status. The separate current audit supplies source correspondence for the exact revised proposal; the linked original CI evidence supplies elaboration of these target bytes. Protected owner admission remains the authority for readiness, and eventual proof acceptance still needs the independent checker receipt and original credit.

准备提案及其原始历史保留当时的草稿状态记录。当前独立审计给出此修订提案的来源对应判断，所链接的原始 CI 证据证明这些命题字节已经实际编译。可参与状态仍由受保护的维护者准入决定；后续证明接收仍须独立检查器回执并保留原有署名。
