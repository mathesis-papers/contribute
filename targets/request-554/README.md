# Exact attained success for equal-overlap ensembles / 等重叠系综的精确且可达最优成功率

Status: **preparing**. The separate whole-source audit supports the preserved original draft. This checker compatibility revision awaits independent review and audit rebinding, actual pinned Lean elaboration, the closed-Prop check and protected maintainer admission. No proof receipt, completion or credit is issued.

状态：**准备中**。独立全文来源审计支持所保留的原始草稿；本次检查器兼容修订仍待独立复核和审计重新绑定、实际固定环境 Lean 编译、closed-Prop 检查及受保护的维护者准入。当前不接收此目标的固定证明提交，也未发放证明回执、完成状态或积分。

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

Discuss the mathematics on the [existing shared request #554](https://github.com/the-omega-institute/trureturing-requests/issues/554). While this candidate is preparing, source and preparation corrections belong in protected target maintenance. For a currently admitted proof entry, see [request #563](../request-563/Target.lean) or [request #97](../request-97/README.md).

请在[已有共享请求 #554](https://github.com/the-omega-institute/trureturing-requests/issues/554)讨论数学；准备阶段的来源与命题修订走受保护的目标维护流程。现有可接收证明的入口是 [#563](../request-563/Target.lean) 和 [#97](../request-97/README.md)。

After actual pinned CI and maintainer admission, follow the [fixed-target contribution instructions](../../CONTRIBUTING.md): prove this exact closed proposition in `proofs/request-554/Solution.lean`, with optional helpers under `proofs/request-554/Modules/`. Retain every quantified case, assumption and conclusion. Target, environment and accepted proof bytes keep their existing authority.

实际固定环境 CI 与维护者准入完成后，按[固定目标贡献步骤](../../CONTRIBUTING.md)，在 `proofs/request-554/Solution.lean` 证明此精确闭合命题；辅助模块可放在 `proofs/request-554/Modules/`。保留全部量词、假设、结论及边界情形。

## Exact inputs / 精确输入

- [Target.lean](Target.lean), SHA-256 `4ebb1f72e6ecbfcf449a13fa5e3d7b05302c9fdc01c7a87fbc14952010a836f6`.
- [Current author-side proposal](../../preparation/request-554/proposal.json) and [compatibility change record](../../preparation/request-554/compatibility-revision.json). The [original proposal](../../preparation/request-554/history/checker-compatibility-original/proposal.json), [original Target](../../preparation/request-554/history/checker-compatibility-original/Target.lean) and [original independent audit](../../preparation/request-554/history/checker-compatibility-original/audit.json) are preserved byte-for-byte; the [current audit file](../../preparation/request-554/audit.json) still covers that original proposal and is stale for this revision.
- Canonical title/body SHA-256: `a668e4c43ccab8dd61953a6c596de29331a9bbdd9a6be23595cbfb6ddac27208`. Later canonical edits require renewed source review.
- [note.tex](../../preparation/request-554/sources/note.tex): Section 2, Lemma 3 (lem:symmetric), complete square-root measurement/dual-certificate proof. SHA-256 `f44bd05790f9089fc326c6f039641cb9cf314664cc69abac177a063d344172a2`.

The original source audit establishes its recorded judgment on the original draft. It does not approve this revised proposal. Only independent source review may rebind the audit; compilation establishes elaboration only, and eventual proof acceptance still needs the independent checker receipt and original credit.

原始来源审计仅建立对原始草稿的对应判断，不批准本次修订。审计只能在独立来源复核后重新绑定；编译只证明可编译，后续证明接收仍须独立检查器回执并保留原有署名。
