# Exact attained success for equal-overlap ensembles / 等重叠系综的精确且可达最优成功率

Status: **ready** in this registry. The [independent source audit](../../preparation/request-554/audit.json) supports this exact revised proposal. [Pinned CI 46297142980](https://github.com/mathesis-papers/contribute/actions/runs/46297142980) elaborated the unchanged target and passed the closed-Prop guard; its [original evidence](../../preparation/target-elaboration-46297142980/README.md) is preserved here. Readiness takes effect through the protected maintainer merge; use the default branch for a proof PR. Target preparation grants no proof receipt, completion or credit.

状态：本注册表中为**可参与证明**。独立来源审计已绑定此修订的精确提案，固定环境 CI 已实际编译未改动的命题并通过 closed-Prop 检查，原始证据已永久保留。准入经受保护的维护者合并生效；提交证明时以默认分支为准。目标准备本身不产生证明回执、完成状态或积分。

## Mathematics and value / 数学与价值

For n≥3 equiprobable normalized pure states with constant real overlap c in [−1/(n−1),1], the optimal success is Fₙ(c)=(√(1+(n−1)c)+(n−1)√(1−c))²/n² and some POVM attains it. On [0,1], Fₙ is nonincreasing. Singular endpoint Gram matrices and arbitrary finite ambient dimensions are included.

对 n≥3 个等先验归一化纯态，若实数公共重叠 c 属于 [−1/(n−1),1]，最优成功率就是 Fₙ(c)=(√(1+(n−1)c)+(n−1)√(1−c))²/n²，并且存在达到此值的 POVM。Fₙ 在 [0,1] 上单调不增，包含奇异端点和任意有限环境维数。

This exact measurement value evaluates the flat three-sensor counterexample and supplies the scalar optimization after the symmetry reduction. The negative-overlap and singular cases are needed for the full Gram statement.

该精确测量值用于计算三传感器平坦反例，并在对称化以后把全局优化化为标量问题。负重叠和奇异端点是完整 Gram 结论的一部分。

## Proof contribution and credit / 证明贡献与署名

Construct the square-root measurement on the Gram ensemble, establish the matching positive-semidefinite dual certificate, transfer it to any equal-Gram ensemble, and prove monotonicity with continuous endpoints.

需要在 Gram 系综上构造平方根测量，证明匹配的半正定对偶证书，再传回任意同 Gram 系综，并利用连续性保留单调性的端点。

The note proof is by Haobo Ma (Chrono AI) and Wenlin Zhang (NUS and Chrono AI). It explicitly credits Eldar–Forney for square-root measurement theory and Zhan–Gupta–Hillery for the equal-overlap formula; the sensor Gram/optimization context is credited to Skotiniotis and collaborators. No novelty claim is attached to this formalization.

论文中的证明由 Haobo Ma（Chrono AI）与 Wenlin Zhang（NUS 与 Chrono AI）给出，并明确保留 Eldar–Forney 的平方根测量理论、Zhan–Gupta–Hillery 的等重叠公式以及 Skotiniotis 等人的传感器工作署名。形式化不宣称新数学发现。

## Preparation route / 准备路线

Editorial priority: `next`. Use request #552 to pass between arbitrary ensembles and their Gram model. A square-root measurement and matching PSD certificate give the attained optimum; monotonicity supports the source's scalar optimization.

编辑建议：552提供任意系综与Gram模型间的传递；随后平方根测量和PSD对偶证书给出完整最优值，正重叠区间的单调性支持原文标量优化。

Prerequisites: Gram spectra, PSD square roots, measurement certificates and radical inequalities; Hermitian spectral calculus, trace sums, attainment and real square-root monotonicity.

数学背景：PSD平方根和Gram谱；测量上界证书；平方根公式及单调性。Lean 背景：Hermitian谱/PSD平方根；有限trace求和；Real.sqrt导数或等价不等式；最优值达到性。

Effort: A full optimum and certificate theorem including negative overlaps and singular endpoints; the positive-overlap case alone is incomplete.

工作性质：完整最优值与证书定理；包含负重叠和奇异端点，不能只重做正重叠特例。

Recorded source proof inputs or construction reuse: #552. These are editorial reuse routes; a complete equivalent proof may supply the same input. They add no CI or admission gate.

首个可核对步骤：先在sqrt(G)e_i模型上构造达到公式的测量及匹配PSD上界，再用552传递到任意环境，最后处理单调性和连续端点。

记录的依赖只是原文证明输入或构造方法的复用路线，不新增 CI 或准入条件；完整等价证明也可提供同一输入。阶段性引理不能代替整个目标。

## Participate / 参与

1. [Fork the repository](https://github.com/the-omega-institute/mathesis-contribute/fork)
   from current `main`. Read [Target.lean](Target.lean), the linked source and
   current source audit, and check that no accepted `proofs/request-554/Solution.lean` exists on `main`.
2. Write the full proof in **`proofs/request-554/Solution.lean`**, yourself or with
   your own AI. Start with the declaration below. Optional helpers belong only
   in `proofs/request-554/Modules/**/*.lean`; keep the target and environment fixed.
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
Shared request: https://github.com/the-omega-institute/trureturing-requests/issues/554
Target: request-554
```

流程：fork 当前 `main` → 只编写上述 `Solution.lean` 及可选辅助模块 →
向 **`the-omega-institute/mathesis-contribute:main`** 提交 PR，复制上面的两行正文。
欢迎使用自己的 AI；无需本地安装 Lean。CI 独立检查完整固定命题的证明，
根据实际日志修改并推送到同一个 PR。详见[贡献指南](../../CONTRIBUTING.md)。

You may ask questions, share a proof plan or use `/claim` in
[shared request #554](https://github.com/the-omega-institute/trureturing-requests/issues/554).
Coordination is optional; CI does not require a claim. 共享请求可用于提问、讨论和
自愿认领；无需先认领即可提交证明。

## Exact inputs / 精确输入

- [Target.lean](Target.lean), SHA-256 `4ebb1f72e6ecbfcf449a13fa5e3d7b05302c9fdc01c7a87fbc14952010a836f6`.
- [Current author-side proposal](../../preparation/request-554/proposal.json) and [compatibility change record](../../preparation/request-554/compatibility-revision.json). The [original proposal](../../preparation/request-554/history/checker-compatibility-original/proposal.json), [original Target](../../preparation/request-554/history/checker-compatibility-original/Target.lean) and [original independent audit](../../preparation/request-554/history/checker-compatibility-original/audit.json) are preserved byte-for-byte; the [current audit file](../../preparation/request-554/audit.json) now binds the exact revised proposal digest and records its independent whole-source and compatibility-delta review.
- Canonical title/body SHA-256: `a668e4c43ccab8dd61953a6c596de29331a9bbdd9a6be23595cbfb6ddac27208`. Later canonical edits require renewed source review.
- [note.tex](../../preparation/request-554/sources/note.tex): Section 2, Lemma 3 (lem:symmetric), complete square-root measurement/dual-certificate proof. SHA-256 `f44bd05790f9089fc326c6f039641cb9cf314664cc69abac177a063d344172a2`.

The preparation proposal and its original history retain their recorded drafting status. The separate current audit supplies source correspondence for the exact revised proposal; the linked original CI evidence supplies elaboration of these target bytes. Protected owner admission remains the authority for readiness, and eventual proof acceptance still needs the independent checker receipt and original credit.

准备提案及其原始历史保留当时的草稿状态记录。当前独立审计给出此修订提案的来源对应判断，所链接的原始 CI 证据证明这些命题字节已经实际编译。可参与状态仍由受保护的维护者准入决定；后续证明接收仍须独立检查器回执并保留原有署名。
