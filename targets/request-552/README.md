# Transport all measurement probabilities across equal Gram matrices / 相同Gram矩阵传递全部测量概率

Status: **preparing**. The separate whole-source audit supports the preserved original draft. This checker compatibility revision awaits independent review and audit rebinding, actual pinned Lean elaboration, the closed-Prop check and protected maintainer admission. No proof receipt, completion or credit is issued.

状态：**准备中**。独立全文来源审计支持所保留的原始草稿；本次检查器兼容修订仍待独立复核和审计重新绑定、实际固定环境 Lean 编译、closed-Prop 检查及受保护的维护者准入。当前不接收此目标的固定证明提交，也未发放证明回执、完成状态或积分。

## Mathematics and value / 数学与价值

Every finite labelled ensemble of normalized complex vectors has exactly the same attainable labelled POVM probability tables as any ensemble with the same Gram matrix, even in another ambient dimension. Consequently every fixed probability distribution on the labels has the same optimal minimum-error success.

对有限个有标签的归一化复向量，只要两个系综的 Gram 矩阵相同，即使环境维数不同，其全部有限标签 POVM 概率表也完全相同。因此，任意固定先验分布下的最小错误判别最优成功率相同。

A discrimination experiment depends only on the ensemble Gram matrix. This lets a direct-sum or flat-family construction transfer back to a physical sensor probe, while preserving every outcome probability rather than just one score.

这个结果使判别实验只依赖 Gram 矩阵，从而把直和构造或平坦族的测量结果传回真实传感器探针。保留每个标签的概率也能用于无歧义判别。

## Proof contribution and credit / 证明贡献与署名

Construct the isometry between ensemble spans, compress each POVM, transport it and extend over the orthogonal complement; prove both directions. The fixed-prior optimum is then a consequence of equality of attainable statistics.

需要在两个向量张成空间之间构造等距映射，压缩并传递 POVM，再把测量延拓到正交补；两个方向都必须证明。最优成功率相同应从全部可达概率表相同推出。

The written Lemma 1 is by Haobo Ma (Chrono AI) and Wenlin Zhang (NUS and Chrono AI). The manuscript identifies earlier detector-sensor and square-root measurement work separately. Sirui Lu and the QICLean/TNLean contributors retain credit for the inspected same-codomain unitary theorem.

书面引理由 Haobo Ma（Chrono AI）和 Wenlin Zhang（NUS 与 Chrono AI）给出。保留原文对探测器传感器模型及平方根测量的既有工作署名，也保留 Sirui Lu、QICLean 和 TNLean 对同环境维数酉延拓定理的贡献。

## Preparation route / 准备路线

Editorial priority: `next`. Equality of Gram matrices transports complete labelled POVM statistics across different ambient dimensions. This supplies the arbitrary-ensemble step in request #554 and later direct-sum arguments.

编辑建议：为不同维数系综提供统一测量传递接口；554的任意环境维数最优值证明直接用到这种Gram传递，原文的直和与平坦族论证也复用它。

Prerequisites: Finite-dimensional Gram maps, positive operators and POVMs; Linear isometries, positive-semidefinite matrices, finite operator sums and set equality.

数学背景：有限维Gram与核空间；正算符、正交投影和POVM；最优成功率。Lean 背景：有限维内积空间与线性等距；Matrix.PosSemidef或对应二次型；有限算符和与Set等式。

Effort: A foundational linear-algebra theorem: full probability tables, both directions and different ambient dimensions go beyond a same-dimension unitary statement.

工作性质：有限维线性代数供应定理；全概率表、双向传递和不同维数比单个酉矩阵结论更广。

Recorded source proof inputs or construction reuse: None recorded in this cohort. These are editorial reuse routes; a complete equivalent proof may supply the same input. They add no CI or admission gate.

首个可核对步骤：从Gram相等构造张成空间之间的等距映射，先做单个正算符的压缩/传递，再延拓整个POVM并证明全部标签概率表相等。

记录的依赖只是原文证明输入或构造方法的复用路线，不新增 CI 或准入条件；完整等价证明也可提供同一输入。阶段性引理不能代替整个目标。

## Participate / 参与

Discuss the mathematics on the [existing shared request #552](https://github.com/the-omega-institute/trureturing-requests/issues/552). While this candidate is preparing, source and preparation corrections belong in protected target maintenance. For a currently admitted proof entry, see [request #563](../request-563/Target.lean) or [request #97](../request-97/README.md).

请在[已有共享请求 #552](https://github.com/the-omega-institute/trureturing-requests/issues/552)讨论数学；准备阶段的来源与命题修订走受保护的目标维护流程。现有可接收证明的入口是 [#563](../request-563/Target.lean) 和 [#97](../request-97/README.md)。

After actual pinned CI and maintainer admission, follow the [fixed-target contribution instructions](../../CONTRIBUTING.md): prove this exact closed proposition in `proofs/request-552/Solution.lean`, with optional helpers under `proofs/request-552/Modules/`. Retain every quantified case, assumption and conclusion. Target, environment and accepted proof bytes keep their existing authority.

实际固定环境 CI 与维护者准入完成后，按[固定目标贡献步骤](../../CONTRIBUTING.md)，在 `proofs/request-552/Solution.lean` 证明此精确闭合命题；辅助模块可放在 `proofs/request-552/Modules/`。保留全部量词、假设、结论及边界情形。

## Exact inputs / 精确输入

- [Target.lean](Target.lean), SHA-256 `34e8dd2fa1a366fab3754db2ced77ef4b1d330151dde608624cc286e42c4e33f`.
- [Current author-side proposal](../../preparation/request-552/proposal.json) and [compatibility change record](../../preparation/request-552/compatibility-revision.json). The [original proposal](../../preparation/request-552/history/checker-compatibility-original/proposal.json), [original Target](../../preparation/request-552/history/checker-compatibility-original/Target.lean) and [original independent audit](../../preparation/request-552/history/checker-compatibility-original/audit.json) are preserved byte-for-byte; the [current audit file](../../preparation/request-552/audit.json) still covers that original proposal and is stale for this revision.
- Canonical title/body SHA-256: `6353b199ad813cee9e13945899cdffe81688bdec61bda1671147615ee74c392a`. Later canonical edits require renewed source review.
- [note.tex](../../preparation/request-552/sources/note.tex): Section 1, Lemma 1 (lem:gram) and complete span-isometry/POVM extension proof. SHA-256 `f44bd05790f9089fc326c6f039641cb9cf314664cc69abac177a063d344172a2`.

The original source audit establishes its recorded judgment on the original draft. It does not approve this revised proposal. Only independent source review may rebind the audit; compilation establishes elaboration only, and eventual proof acceptance still needs the independent checker receipt and original credit.

原始来源审计仅建立对原始草稿的对应判断，不批准本次修订。审计只能在独立来源复核后重新绑定；编译只证明可编译，后续证明接收仍须独立检查器回执并保留原有署名。
