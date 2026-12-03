# The even-dimensional obstruction for the cyclic almost-flat ansatz / 循环几乎平坦ansatz的偶维障碍

Status: **ready** in this registry. The [independent source audit](../../preparation/request-846/audit.json) supports this exact revised proposal. [Pinned CI 46297142980](https://github.com/mathesis-papers/contribute/actions/runs/46297142980) elaborated the unchanged target and passed the closed-Prop guard; its [original evidence](../../preparation/target-elaboration-46297142980/README.md) is preserved here. Readiness takes effect through the protected maintainer merge; use the default branch for a proof PR. Target preparation grants no proof receipt, completion or credit.

状态：本注册表中为**可参与证明**。独立来源审计已绑定此修订的精确提案，固定环境 CI 已实际编译未改动的命题并通过 closed-Prop 检查，原始证据已永久保留。准入经受保护的维护者合并生效；提交证明时以默认分支为准。目标准备本身不产生证明回执、完成状态或积分。

## Mathematics and value / 数学与价值

For every even cyclic dimension d≥2, no vector with the stated almost-flat reflection ansatz becomes a Weyl–Heisenberg SIC fiducial on normalization.

对每个偶数循环维数 d≥2，满足指定几乎平坦反射条件的向量，经归一化后都不可能成为 Weyl–Heisenberg SIC fiducial。

This makes the parity boundary of the overlap argument explicit. It restricts this cyclic ansatz and does not rule out the different tensor-product constructions in dimensions 4p.

该结论准确说明重叠论证的奇偶边界，限制的是这里的循环坐标 ansatz，不排除维数 4p 中采用另一张量积 ansatz 的构造。

## Proof contribution and credit / 证明贡献与署名

Carry the same aggregate Fourier identity into even dimension. The unique nonzero half-period has Aₕ=L and a negative squared phase; compare its contribution with the other d−2 terms to obtain the strict contradiction.

需要把同一个 Fourier 聚合恒等式用于偶数维数。非零半周期 h 的 Aₕ=L 且平方相位为负；将其与其余 d−2 项的上界比较，得到严格矛盾。

Fabián Caro Pérez, Victor Gonzalez Avella and Dardo Goyeneche proved that real fiducial states covariant under the standard Weyl–Heisenberg group do not exist in any even dimension (Mutually unbiased frames, Quantum 6 (2022), 851, Proposition 7; DOI:10.22331/q-2022-11-03-851). The present cyclic almost-flat obstruction is a consequence: −iv has conjugate-reflected coordinates, its unitary discrete Fourier transform is real, and the Fourier transform permutes standard Weyl displacements up to scalar phases, preserving SIC. Haobo Ma (Chrono AI, Singapore) and Wenlin Zhang (NUS and Chrono AI, Singapore) also give the direct aggregate proof in their version-2 note. Bengtsson and Grassl posed the distinct odd-dimensional overlap conjecture; Appleby–Dang–Fuchs supplied the quartic Fourier criterion. Existing Lean authors retain their credit. This target formalizes a known consequence and claims no new mathematical discovery.

Fabián Caro Pérez、Victor Gonzalez Avella 与 Dardo Goyeneche 在 Mutually unbiased frames（Quantum 6，2022，851）命题 7（DOI:10.22331/q-2022-11-03-851）证明：标准 Weyl–Heisenberg 群协变的实 fiducial 在任何偶数维都不存在。这里的循环几乎平坦障碍是该既有定理的推论：−iv 满足共轭反射关系，其酉离散 Fourier 变换为实向量；Fourier 变换将标准 Weyl 位移按标量相位置换，因而保留 SIC 条件。Haobo Ma（Chrono AI，新加坡）与 Wenlin Zhang（NUS 与 Chrono AI，新加坡）还在第二版 note 中给出直接聚合证明。Bengtsson 与 Grassl 提出的是另一项奇数维重叠猜想；Appleby–Dang–Fuchs 提供四次 Fourier 判据，已有 Lean 作者保留署名。本任务形式化已有推论，不宣称新的数学发现。

## Preparation route / 准备路线

Editorial priority: `next`. The half-period provides a precise even-dimensional boundary using Fourier suppliers that do not assume odd dimension. Retain the 2022 real-fiducial attribution separately from the note's direct cyclic argument.

编辑建议：半周期给出明确的奇偶边界，且可复用不要求奇数维的Fourier前置引理。先行2022实fiducial结果署名已修订并经当前审计绑定支持；它适合作为熟悉本组定义后的范围桥接。

Prerequisites: Half-periods in even cyclic groups and Fourier aggregate bounds; ZMod counting, squares of purely imaginary unit numbers and strict real inequalities.

数学背景：偶数循环群半周期；Fourier聚合与实部上界；先行实fiducial定理的范围。Lean 背景：ZMod偶维半周期计数；单位模纯虚数平方；有限项实部界和严格不等式。

Effort: A parity boundary for the cyclic ansatz, with prior-source credit; it does not assert nonexistence of general even-dimensional SICs.

工作性质：已知数学的奇偶边界桥接；范围限于循环ansatz，不是一般偶维SIC不存在。

Recorded source proof inputs or construction reuse: None recorded in this cohort. These are editorial reuse routes; a complete equivalent proof may supply the same input. They add no CI or admission gate.

首个可核对步骤：复用不要求奇数维的前置Fourier引理，单独处理唯一非零半周期并证明严格矛盾；保留2022实fiducial结果与Ma/Zhang直接聚合证明的不同署名。

记录的依赖只是原文证明输入或构造方法的复用路线，不新增 CI 或准入条件；完整等价证明也可提供同一输入。阶段性引理不能代替整个目标。

## Participate / 参与

1. [Fork the repository](https://github.com/the-omega-institute/mathesis-contribute/fork)
   from current `main`. Read [Target.lean](Target.lean), the linked source and
   current source audit, and check that no accepted `proofs/request-846/Solution.lean` exists on `main`.
2. Write the full proof in **`proofs/request-846/Solution.lean`**, yourself or with
   your own AI. Start with the declaration below. Optional helpers belong only
   in `proofs/request-846/Modules/**/*.lean`; keep the target and environment fixed.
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
Shared request: https://github.com/the-omega-institute/trureturing-requests/issues/846
Target: request-846
```

流程：fork 当前 `main` → 只编写上述 `Solution.lean` 及可选辅助模块 →
向 **`the-omega-institute/mathesis-contribute:main`** 提交 PR，复制上面的两行正文。
欢迎使用自己的 AI；无需本地安装 Lean。CI 独立检查完整固定命题的证明，
根据实际日志修改并推送到同一个 PR。详见[贡献指南](../../CONTRIBUTING.md)。

You may ask questions, share a proof plan or use `/claim` in
[shared request #846](https://github.com/the-omega-institute/trureturing-requests/issues/846).
Coordination is optional; CI does not require a claim. 共享请求可用于提问、讨论和
自愿认领；无需先认领即可提交证明。

## Exact inputs / 精确输入

- [Target.lean](Target.lean), SHA-256 `2a6d5b65187e50a37a235d28a268d8fbcc1cef08cf732b257debd3d60c64202f`.
- [Current author-side proposal](../../preparation/request-846/proposal.json) and [compatibility change record](../../preparation/request-846/compatibility-revision.json). The [original proposal](../../preparation/request-846/history/checker-compatibility-original/proposal.json), [original Target](../../preparation/request-846/history/checker-compatibility-original/Target.lean) and [original independent audit](../../preparation/request-846/history/checker-compatibility-original/audit.json) are preserved byte-for-byte; the [current audit file](../../preparation/request-846/audit.json) now binds the exact revised proposal digest and records its independent whole-source and compatibility-delta review.
- Canonical title/body SHA-256: `2c4352868e1188613bee7579b6aa703933befeb393c39656ef8ce22165c003ad`. Later canonical edits require renewed source review.
- [note.tex](../../preparation/request-846/sources/note.tex): Complete self-contained note; Section 1 definitions and Fourier proof, Section 2 consequences, Section 3 Proposition 3 and converse, bibliography. SHA-256 `cdd87b34c27091c49f6ed30d41f97444b5b4a10f672912c196ac51bb6ac00c1d`.

The preparation proposal and its original history retain their recorded drafting status. The separate current audit supplies source correspondence for the exact revised proposal; the linked original CI evidence supplies elaboration of these target bytes. Protected owner admission remains the authority for readiness, and eventual proof acceptance still needs the independent checker receipt and original credit.

准备提案及其原始历史保留当时的草稿状态记录。当前独立审计给出此修订提案的来源对应判断，所链接的原始 CI 证据证明这些命题字节已经实际编译。可参与状态仍由受保护的维护者准入决定；后续证明接收仍须独立检查器回执并保留原有署名。
