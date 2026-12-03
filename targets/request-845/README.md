# A signed symmetric-Weyl displacement sum / 保留符号的对称Weyl位移求和

Status: **ready** in this registry. The [independent source audit](../../preparation/request-845/audit.json) supports this exact revised proposal. [Pinned CI 46297142980](https://github.com/mathesis-papers/contribute/actions/runs/46297142980) elaborated the unchanged target and passed the closed-Prop guard; its [original evidence](../../preparation/target-elaboration-46297142980/README.md) is preserved here. Readiness takes effect through the protected maintainer merge; use the default branch for a proof PR. Target preparation grants no proof receipt, completion or credit.

状态：本注册表中为**可参与证明**。独立来源审计已绑定此修订的精确提案，固定环境 CI 已实际编译未改动的命题并通过 closed-Prop 检查，原始证据已永久保留。准入经受保护的维护者合并生效；提交证明时以默认分支为准。目标准备本身不产生证明回执、完成状态或积分。

## Mathematics and value / 数学与价值

In odd cyclic dimension, for every normalized almost-flat SIC vector and every nonzero a, with Dₐᵦ=ω^(ab/2)XᵃZᵇ and division by two in Z/dZ, the sum over b≠0 of ⟨ψ,Dₐᵦψ⟩ is −√(d+1)⟨ψ,Xᵃψ⟩.

在奇数循环维数下，对归一化的几乎平坦 SIC 向量和每个非零 a，取 Dₐᵦ=ω^(ab/2)XᵃZᵇ，其中除以 2 在 Z/dZ 内进行，则对所有 b≠0 的重叠求和等于 −√(d+1)⟨ψ,Xᵃψ⟩。

Summing phase-sensitive Weyl overlaps is a stronger convention check than comparing SIC magnitudes. The sign and modular half are necessary for subsequent identities.

对含相位的 Weyl 重叠求和，比只验证 SIC 模长更严格；负号和模意义下的二分之一都是后续恒等式必需的约定。

## Proof contribution and credit / 证明贡献与署名

Use character orthogonality to select r=−a/2, apply reflection and the exact normalized shift equation, and subtract the b=0 term. Cover composite odd d where division by two remains valid.

利用特征正交性选出 r=−a/2，应用反射关系与准确的归一化移位方程，再减去 b=0 项。必须包括所有奇合数维数。

Bengtsson and Grassl posed the almost-flat SIC overlap conjecture in arXiv:2512.13201v1. The complete written proof and extensions used here are by Haobo Ma (Chrono AI) and Wenlin Zhang (NUS and Chrono AI), in their published version-2 note. Appleby–Dang–Fuchs supplied the quartic Fourier criterion; all existing Lean authors retain credit. These are formalization tasks for written results.

原始几乎平坦 SIC 重叠猜想由 Bengtsson 与 Grassl 在 arXiv:2512.13201v1 提出。这里采用 Haobo Ma（Chrono AI）与 Wenlin Zhang（NUS 与 Chrono AI）第二版论文中的完整书面证明及推广，并保留 Appleby–Dang–Fuchs 的四次 Fourier 判据和已有 Lean 作者署名。这些任务不宣称新的数学发现。

## Preparation route / 准备路线

Editorial priority: `next`. After the normalized shift supplier in request #843, or a proved equivalent, finite character projection and removal of the b=0 term yield the exact signed Weyl sum. This is a phase-convention bridge.

编辑建议：843或等价既有移位供应结果到位后，有限特征投影与b=0项相减给出精确带符号结论；它是相位约定桥接，不是又一个模长结论。

Prerequisites: Invertibility of two modulo odd integers and finite character projection; ZMod units, conjugate reflection, finite-sum removal and displacement phases.

数学背景：奇数模数中2可逆；有限特征投影；复共轭反射。Lean 背景：ZMod单位与逆；Finset求和删项；相位标量与矩阵位移定义桥接。

Effort: A focused phase sum once its supplier is available; include composite odd dimensions and the negative sign, rather than only a modulus.

工作性质：供应后较集中的相位求和；复合奇数维也必须包含。

Recorded source proof inputs or construction reuse: #843. These are editorial reuse routes; a complete equivalent proof may supply the same input. They add no CI or admission gate.

首个可核对步骤：先在奇数ZMod d中建立除以2，再把特征和投影到r=-a/2，使用反射、843并扣除b=0项。

记录的依赖只是原文证明输入或构造方法的复用路线，不新增 CI 或准入条件；完整等价证明也可提供同一输入。阶段性引理不能代替整个目标。

## Participate / 参与

1. [Fork the repository](https://github.com/the-omega-institute/mathesis-contribute/fork)
   from current `main`. Read [Target.lean](Target.lean), the linked source and
   current source audit, and check that no accepted `proofs/request-845/Solution.lean` exists on `main`.
2. Write the full proof in **`proofs/request-845/Solution.lean`**, yourself or with
   your own AI. Start with the declaration below. Optional helpers belong only
   in `proofs/request-845/Modules/**/*.lean`; keep the target and environment fixed.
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
Shared request: https://github.com/the-omega-institute/trureturing-requests/issues/845
Target: request-845
```

流程：fork 当前 `main` → 只编写上述 `Solution.lean` 及可选辅助模块 →
向 **`the-omega-institute/mathesis-contribute:main`** 提交 PR，复制上面的两行正文。
欢迎使用自己的 AI；无需本地安装 Lean。CI 独立检查完整固定命题的证明，
根据实际日志修改并推送到同一个 PR。详见[贡献指南](../../CONTRIBUTING.md)。

You may ask questions, share a proof plan or use `/claim` in
[shared request #845](https://github.com/the-omega-institute/trureturing-requests/issues/845).
Coordination is optional; CI does not require a claim. 共享请求可用于提问、讨论和
自愿认领；无需先认领即可提交证明。

## Exact inputs / 精确输入

- [Target.lean](Target.lean), SHA-256 `f6462713cfc37afa41394941015eed79272406eb5ae4f52bf7d57de53fd968aa`.
- [Current author-side proposal](../../preparation/request-845/proposal.json) and [compatibility change record](../../preparation/request-845/compatibility-revision.json). The [original proposal](../../preparation/request-845/history/checker-compatibility-original/proposal.json), [original Target](../../preparation/request-845/history/checker-compatibility-original/Target.lean) and [original independent audit](../../preparation/request-845/history/checker-compatibility-original/audit.json) are preserved byte-for-byte; the [current audit file](../../preparation/request-845/audit.json) now binds the exact revised proposal digest and records its independent whole-source and compatibility-delta review.
- Canonical title/body SHA-256: `a281d8c9be704ffc6d19acf180c3220ca8ff67f621e996b020d16013b5a0c9f7`. Later canonical edits require renewed source review.
- [note.tex](../../preparation/request-845/sources/note.tex): Complete self-contained note; Section 1 definitions and Fourier proof, Section 2 consequences, Section 3 Proposition 3 and converse, bibliography. SHA-256 `cdd87b34c27091c49f6ed30d41f97444b5b4a10f672912c196ac51bb6ac00c1d`.

The preparation proposal and its original history retain their recorded drafting status. The separate current audit supplies source correspondence for the exact revised proposal; the linked original CI evidence supplies elaboration of these target bytes. Protected owner admission remains the authority for readiness, and eventual proof acceptance still needs the independent checker receipt and original credit.

准备提案及其原始历史保留当时的草稿状态记录。当前独立审计给出此修订提案的来源对应判断，所链接的原始 CI 证据证明这些命题字节已经实际编译。可参与状态仍由受保护的维护者准入决定；后续证明接收仍须独立检查器回执并保留原有署名。
