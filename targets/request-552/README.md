# Transport all measurement probabilities across equal Gram matrices / 相同Gram矩阵传递全部测量概率

Status: **ready** in this registry. The [independent source audit](../../preparation/request-552/audit.json) supports this exact revised proposal. [Pinned CI 46297142980](https://github.com/mathesis-papers/contribute/actions/runs/46297142980) elaborated the unchanged target and passed the closed-Prop guard; its [original evidence](../../preparation/target-elaboration-46297142980/README.md) is preserved here. Readiness takes effect through the protected maintainer merge; use the default branch for a proof PR. Target preparation grants no proof receipt, completion or credit.

状态：本注册表中为**可参与证明**。独立来源审计已绑定此修订的精确提案，固定环境 CI 已实际编译未改动的命题并通过 closed-Prop 检查，原始证据已永久保留。准入经受保护的维护者合并生效；提交证明时以默认分支为准。目标准备本身不产生证明回执、完成状态或积分。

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

1. [Fork the repository](https://github.com/the-omega-institute/mathesis-contribute/fork)
   from current `main`. Read [Target.lean](Target.lean), the linked source and
   current source audit, and check that no accepted `proofs/request-552/Solution.lean` exists on `main`.
2. Write the full proof in **`proofs/request-552/Solution.lean`**, yourself or with
   your own AI. Start with the declaration below. Optional helpers belong only
   in `proofs/request-552/Modules/**/*.lean`; keep the target and environment fixed.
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
Shared request: https://github.com/the-omega-institute/trureturing-requests/issues/552
Target: request-552
```

流程：fork 当前 `main` → 只编写上述 `Solution.lean` 及可选辅助模块 →
向 **`the-omega-institute/mathesis-contribute:main`** 提交 PR，复制上面的两行正文。
欢迎使用自己的 AI；无需本地安装 Lean。CI 独立检查完整固定命题的证明，
根据实际日志修改并推送到同一个 PR。详见[贡献指南](../../CONTRIBUTING.md)。

You may ask questions, share a proof plan or use `/claim` in
[shared request #552](https://github.com/the-omega-institute/trureturing-requests/issues/552).
Coordination is optional; CI does not require a claim. 共享请求可用于提问、讨论和
自愿认领；无需先认领即可提交证明。

## Exact inputs / 精确输入

- [Target.lean](Target.lean), SHA-256 `34e8dd2fa1a366fab3754db2ced77ef4b1d330151dde608624cc286e42c4e33f`.
- [Current author-side proposal](../../preparation/request-552/proposal.json) and [compatibility change record](../../preparation/request-552/compatibility-revision.json). The [original proposal](../../preparation/request-552/history/checker-compatibility-original/proposal.json), [original Target](../../preparation/request-552/history/checker-compatibility-original/Target.lean) and [original independent audit](../../preparation/request-552/history/checker-compatibility-original/audit.json) are preserved byte-for-byte; the [current audit file](../../preparation/request-552/audit.json) now binds the exact revised proposal digest and records its independent whole-source and compatibility-delta review.
- Canonical title/body SHA-256: `6353b199ad813cee9e13945899cdffe81688bdec61bda1671147615ee74c392a`. Later canonical edits require renewed source review.
- [note.tex](../../preparation/request-552/sources/note.tex): Section 1, Lemma 1 (lem:gram) and complete span-isometry/POVM extension proof. SHA-256 `f44bd05790f9089fc326c6f039641cb9cf314664cc69abac177a063d344172a2`.

The preparation proposal and its original history retain their recorded drafting status. The separate current audit supplies source correspondence for the exact revised proposal; the linked original CI evidence supplies elaboration of these target bytes. Protected owner admission remains the authority for readiness, and eventual proof acceptance still needs the independent checker receipt and original credit.

准备提案及其原始历史保留当时的草稿状态记录。当前独立审计给出此修订提案的来源对应判断，所链接的原始 CI 证据证明这些命题字节已经实际编译。可参与状态仍由受保护的维护者准入决定；后续证明接收仍须独立检查器回执并保留原有署名。
