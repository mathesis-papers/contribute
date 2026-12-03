# General spin quadrupole normalization / 一般自旋四极矩归一化

Status: **ready** in this registry. The [independent source audit](../../preparation/request-251/audit.json) supports this exact revised proposal. [Pinned CI 46297142980](https://github.com/mathesis-papers/contribute/actions/runs/46297142980) elaborated the unchanged target and passed the closed-Prop guard; its [original evidence](../../preparation/target-elaboration-46297142980/README.md) is preserved here. Readiness takes effect through the protected maintainer merge; use the default branch for a proof PR. Target preparation grants no proof receipt, completion or credit.

状态：本注册表中为**可参与证明**。独立来源审计已绑定此修订的精确提案，固定环境 CI 已实际编译未改动的命题并通过 closed-Prop 检查，原始证据已永久保留。准入经受保护的维护者合并生效；提交证明时以默认分支为准。目标准备本身不产生证明回执、完成状态或积分。

## Mathematics and value / 数学与价值

For any finite-dimensional Hermitian spin representation with cyclic su(2) commutators and Casimir C=j(j+1), the symmetric traceless quadrupoles Qₐᵦ=(JₐJᵦ+JᵦJₐ)/2−(C/3)δₐᵦI satisfy ΣₐᵦQₐᵦ²=C(4C−3)I/6. At spin zero and one-half the sum is zero, so no normalization divides by that scalar.

对满足循环 su(2) 对易关系、Casimir 为 C=j(j+1) 的任意有限维 Hermitian 自旋表示，定义对称无迹四极矩 Qₐᵦ=(JₐJᵦ+JᵦJₐ)/2−(C/3)δₐᵦI，则 ΣₐᵦQₐᵦ²=C(4C−3)I/6。自旋零和二分之一时该和为零，不允许暗中除以此归一化标量。

When λ=C(4C−3)/6 is positive, Kₐᵦ=Qₐᵦ/√λ gives ΣₐᵦKₐᵦ†Kₐᵦ=I and hence a trace-preserving quadrupole Kraus channel. At spin zero and one-half, λ=0 and all the Hermitian quadrupoles vanish; this rescaling is unavailable. The identity separates the general algebra, including those zero cases, from the particular spin-four counterexample.

当 λ=C(4C−3)/6 为正时，令 Kₐᵦ=Qₐᵦ/√λ，即有 ΣₐᵦKₐᵦ†Kₐᵦ=I，从而得到保迹的四极矩 Kraus 信道。自旋零和二分之一时 λ=0，所有 Hermitian 四极矩都为零，不能采用这一缩放。该恒等式把包含零值边界的通用代数与具体自旋四反例分开。

## Proof contribution and credit / 证明贡献与署名

Derive the double-commutator identity, reduce ΣₐJₐJᵦJₐ to (C−1)Jᵦ, expand the symmetric products and subtract the scalar trace part. Keep the zero cases without a hidden positivity or invertibility assumption.

需要推出双重对易子恒等式，把 ΣₐJₐJᵦJₐ 化为 (C−1)Jᵦ，展开对称乘积，再减去标量迹部分。必须保留零值边界而不添加隐藏的正性或可逆性假设。

The written Cartesian proof is Lemma 1 of the version-4 note by Haobo Ma (Chrono AI) and Wenlin Zhang (NUS and Chrono AI). The spin-four counterexample was reconstructed from pre-existing upstream Lean work; this algebraic target does not reassign its authorship or claim a new counterexample.

笛卡尔坐标证明见 Haobo Ma（Chrono AI）与 Wenlin Zhang（NUS 与 Chrono AI）第四版论文的引理 1。自旋四反例来自已有上游 Lean 工作的重构；本任务不重新分配该见证的署名，也不宣称新的反例。

## Preparation route / 准备路线

Editorial priority: `start_here`. A focused noncommutative-algebra proof route: general Casimir identities supply the quadrupole sum-of-squares identity independently of a particular spin counterexample. The current source audit supports this exact revision and the preserved pinned CI elaborated it; the remaining contribution is the proof of the fixed target.

编辑建议：一般 Casimir 代数可从特定自旋反例中抽离，给出四极矩平方和恒等式。当前独立审计已支持这一精确修订，保留的固定环境 CI 已实际编译命题；现在需要贡献的是固定目标的完整证明。

Prerequisites: su(2) commutators, Casimir identities and Hermitian quadratic tensors; Noncommutative matrix expansion, finite triple sums and real/complex scalar conversions.

数学背景：su(2)对易子与Casimir；非交换多项式展开；Hermitian二次张量。Lean 背景：Matrix环与非交换恒等式；有限三指标求和；实/复标量与Hermitian。

Effort: Finite algebra and index sums; retain the zero scalar at spin zero and one-half rather than dividing by it.

工作性质：书面论证集中于非交换代数和有限指标求和；必须保留自旋0与1/2的零标量边界，不能隐含除以该标量。

Recorded source proof inputs or construction reuse: None recorded in this cohort. These are editorial reuse routes; a complete equivalent proof may supply the same input. They add no CI or admission gate.

首个可核对步骤：先推导双重对易子恒等式，再化简sum J_a J_b J_a并展开对称无迹二次式；始终保留自旋0与1/2的零标量。

记录的依赖只是原文证明输入或构造方法的复用路线，不新增 CI 或准入条件；完整等价证明也可提供同一输入。阶段性引理不能代替整个目标。

## Participate / 参与

1. [Fork the repository](https://github.com/the-omega-institute/mathesis-contribute/fork)
   from current `main`. Read [Target.lean](Target.lean), the linked source and
   current source audit, and check that no accepted `proofs/request-251/Solution.lean` exists on `main`.
2. Write the full proof in **`proofs/request-251/Solution.lean`**, yourself or with
   your own AI. Start with the declaration below. Optional helpers belong only
   in `proofs/request-251/Modules/**/*.lean`; keep the target and environment fixed.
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
Shared request: https://github.com/the-omega-institute/trureturing-requests/issues/251
Target: request-251
```

流程：fork 当前 `main` → 只编写上述 `Solution.lean` 及可选辅助模块 →
向 **`the-omega-institute/mathesis-contribute:main`** 提交 PR，复制上面的两行正文。
欢迎使用自己的 AI；无需本地安装 Lean。CI 独立检查完整固定命题的证明，
根据实际日志修改并推送到同一个 PR。详见[贡献指南](../../CONTRIBUTING.md)。

You may ask questions, share a proof plan or use `/claim` in
[shared request #251](https://github.com/the-omega-institute/trureturing-requests/issues/251).
Coordination is optional; CI does not require a claim. 共享请求可用于提问、讨论和
自愿认领；无需先认领即可提交证明。

## Exact inputs / 精确输入

- [Target.lean](Target.lean), SHA-256 `4500db7e4d2bda11c8ef6e5f118ae22e0f7bd02f7598385f529bc79ffffd130c`.
- [Current author-side proposal](../../preparation/request-251/proposal.json) and [compatibility change record](../../preparation/request-251/compatibility-revision.json). The [original proposal](../../preparation/request-251/history/checker-compatibility-original/proposal.json), [original Target](../../preparation/request-251/history/checker-compatibility-original/Target.lean) and [original independent audit](../../preparation/request-251/history/checker-compatibility-original/audit.json) are preserved byte-for-byte; the [current audit file](../../preparation/request-251/audit.json) now binds the exact revised proposal digest and records its independent whole-source and compatibility-delta review.
- Canonical title/body SHA-256: `74ba57ad89c36db1f7d0f832b5d5d5f24dd36237b289eda2cda28ce2e0131372`. Later canonical edits require renewed source review.
- [note.tex](../../preparation/request-251/sources/note.tex): Version-4 note, Section 2 Lemma 1 normalization and complete double-commutator proof. SHA-256 `a1a8ce59025f1aae5647ac478ca77d4937f808dd35814cc4d5af75e273119096`.

The preparation proposal and its original history retain their recorded drafting status. The separate current audit supplies source correspondence for the exact revised proposal; the linked original CI evidence supplies elaboration of these target bytes. Protected owner admission remains the authority for readiness, and eventual proof acceptance still needs the independent checker receipt and original credit.

准备提案及其原始历史保留当时的草稿状态记录。当前独立审计给出此修订提案的来源对应判断，所链接的原始 CI 证据证明这些命题字节已经实际编译。可参与状态仍由受保护的维护者准入决定；后续证明接收仍须独立检查器回执并保留原有署名。
