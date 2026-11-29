# A quantitative Cayley-neighborhood constraint for finite groups / 任意有限群的Cayley邻域定量约束

Status: **preparing**. The separate whole-source audit supports the preserved original draft. This checker compatibility revision awaits independent review and audit rebinding, actual pinned Lean elaboration, the closed-Prop check and protected maintainer admission. No proof receipt, completion or credit is issued.

状态：**准备中**。独立全文来源审计支持所保留的原始草稿；本次检查器兼容修订仍待独立复核和审计重新绑定、实际固定环境 Lean 编译、closed-Prop 检查及受保护的维护者准入。当前不接收此目标的固定证明提交，也未发放证明回执、完成状态或积分。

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

Discuss the mathematics on the [existing shared request #839](https://github.com/the-omega-institute/trureturing-requests/issues/839). While this candidate is preparing, source and preparation corrections belong in protected target maintenance. For a currently admitted proof entry, see [request #563](../request-563/Target.lean) or [request #97](../request-97/README.md).

请在[已有共享请求 #839](https://github.com/the-omega-institute/trureturing-requests/issues/839)讨论数学；准备阶段的来源与命题修订走受保护的目标维护流程。现有可接收证明的入口是 [#563](../request-563/Target.lean) 和 [#97](../request-97/README.md)。

After actual pinned CI and maintainer admission, follow the [fixed-target contribution instructions](../../CONTRIBUTING.md): prove this exact closed proposition in `proofs/request-839/Solution.lean`, with optional helpers under `proofs/request-839/Modules/`. Retain every quantified case, assumption and conclusion. Target, environment and accepted proof bytes keep their existing authority.

实际固定环境 CI 与维护者准入完成后，按[固定目标贡献步骤](../../CONTRIBUTING.md)，在 `proofs/request-839/Solution.lean` 证明此精确闭合命题；辅助模块可放在 `proofs/request-839/Modules/`。保留全部量词、假设、结论及边界情形。

## Exact inputs / 精确输入

- [Target.lean](Target.lean), SHA-256 `157d3e2708b0f965c1db1298cdba01d68921e24e85ee7a2ddc22dcd2d8f460a7`.
- [Current author-side proposal](../../preparation/request-839/proposal.json) and [compatibility change record](../../preparation/request-839/compatibility-revision.json). The [original proposal](../../preparation/request-839/history/checker-compatibility-original/proposal.json), [original Target](../../preparation/request-839/history/checker-compatibility-original/Target.lean) and [original independent audit](../../preparation/request-839/history/checker-compatibility-original/audit.json) are preserved byte-for-byte; the [current audit file](../../preparation/request-839/audit.json) still covers that original proposal and is stale for this revision.
- Canonical title/body SHA-256: `68b4eb103d402d74be1b2f5dae8cbaf8432d6fad70380eff0de1a0b56e70f3de`. Later canonical edits require renewed source review.
- [sheffield-note.tex](../../preparation/request-839/sources/sheffield-note.tex): v2, Section 4, Corollary 4 and full proof; Proposition 3 near-subgroup lemma and the oriented-edge/product-one correspondence in Section 3. SHA-256 `447b6dce8a28eb0927a18353665d4b1322aa88cb195e9f4de3f70fc205e7eeb8`.

The original source audit establishes its recorded judgment on the original draft. It does not approve this revised proposal. Only independent source review may rebind the audit; compilation establishes elaboration only, and eventual proof acceptance still needs the independent checker receipt and original credit.

原始来源审计仅建立对原始草稿的对应判断，不批准本次修订。审计只能在独立来源复核后重新绑定；编译只证明可编译，后续证明接收仍须独立检查器回执并保留原有署名。
