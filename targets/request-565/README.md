# Integral lifting and uniqueness for coprime exponent schedules / 互素指数日程的整系数构造与唯一性

Status: **ready** in this registry. The [independent source audit](../../preparation/request-565/audit.json) supports this exact revised proposal. [Pinned CI 46297142980](https://github.com/mathesis-papers/contribute/actions/runs/46297142980) elaborated the unchanged target and passed the closed-Prop guard; its [original evidence](../../preparation/target-elaboration-46297142980/README.md) is preserved here. Readiness takes effect through the protected maintainer merge; use the default branch for a proof PR. Target preparation grants no proof receipt, completion or credit.

状态：本注册表中为**可参与证明**。独立来源审计已绑定此修订的精确提案，固定环境 CI 已实际编译未改动的命题并通过 closed-Prop 检查，原始证据已永久保留。准入经受保护的维护者合并生效；提交证明时以默认分支为准。目标准备本身不产生证明回执、完成状态或积分。

## Mathematics and value / 数学与价值

For every integer c and positive schedule m_n for n≥2 with gcd(m_n,n!)=1, exactly one rational formal series has constant term 1, coefficient of x equal to c, and coefficient of x^n in F^(m_n) zero for every n≥2. It lifts from Z[[x]], all coefficients of F′/F are integers, and m_n divides its coefficient of x^(n−1).

任取整数 c 及对 n≥2 满足 m_n>0、gcd(m_n,n!)=1 的指数序列，恰有一个有理系数形式幂级数 F 满足常数项为 1、一次项为 c，且 F 的 m_n 次幂的 n 次项为零。该级数来自整系数级数，F′/F 的所有系数为整数，并且其 n−1 次项被 m_n 整除。

This identifies precisely why Hanna’s recursive division stays integral and exposes the general lifting mechanism beyond prime exponents. Rational uniqueness is part of the theorem, rather than an assumption about a preselected integer solution.

该结果准确说明 Hanna 递推中的除法为何始终整除，并将有效机制从素数指数推广到任意与阶乘互素的指数。定理还给出有理系数范围内的唯一性，而不是预先假设某个整系数解。

## Proof contribution and credit / 证明贡献与署名

Extend the existing prime-schedule construction to arbitrary integer slopes and all coprime schedules; prove coefficient stability, rational uniqueness and the integral logarithmic derivative uniformly. Reuse #563 and the known prime case when possible.

贡献者需要统一证明任意整数初始斜率、互素指数序列下的系数稳定性、有理唯一性及对数导数整除性；可复用 #563 的低次系数同余及已有素数情形。

Theorem 2 is a written result of Haobo Ma and Wenlin Zhang; Paul D. Hanna posed the original OEIS questions. Existing Mathlib and trureturing contributors retain credit; this request does not claim a new mathematical discovery.

这是 Haobo Ma 与 Wenlin Zhang 的书面定理 2；原始 OEIS 问题由 Paul D. Hanna 提出。保留 Mathlib 与 trureturing 既有贡献者署名，不将形式化工作表述为新的数学发现。

## Preparation route / 准备路线

Editorial priority: `next`. Build on request #563's coefficient congruence to obtain the unique rational series, integral lifting and logarithmic divisibility. Its coefficient-by-coefficient construction is the method reused by request #570.

编辑建议：从563的系数同余进入全级数构造，统一有理唯一性、整数提升和对数导数整除。它的逐次构造机制是570反馈移位的来源。

Prerequisites: Triangular coefficient construction, strong induction and formal logarithmic derivatives; PowerSeries coefficient stability, integral lifting, extensionality and derivative identities.

数学背景：逐项三角构造；系数稳定性和强归纳；形式逆与对数导数。Lean 背景：PowerSeries.mk/coeff/map；整数除法的整除证明；强归纳与系数外延；导数乘法恒等式。

Effort: An infinite coefficient construction with rational uniqueness and integral lifting; the short congruence lemma is an input rather than the entire theorem.

工作性质：完整无限系数构造；短同余引理只是输入，必须同时保留有理唯一性和整数提升。

Recorded source proof inputs or construction reuse: #563. These are editorial reuse routes; a complete equivalent proof may supply the same input. They add no CI or admission gate.

首个可核对步骤：在563可复用后，先证明改变第n项只改变目标系数m_n*t，再构造稳定系数列并给出有理唯一性。

记录的依赖只是原文证明输入或构造方法的复用路线，不新增 CI 或准入条件；完整等价证明也可提供同一输入。阶段性引理不能代替整个目标。

## Participate / 参与

1. [Fork the repository](https://github.com/the-omega-institute/mathesis-contribute/fork)
   from current `main`. Read [Target.lean](Target.lean), the linked source and
   current source audit, and check that no accepted `proofs/request-565/Solution.lean` exists on `main`.
2. Write the full proof in **`proofs/request-565/Solution.lean`**, yourself or with
   your own AI. Start with the declaration below. Optional helpers belong only
   in `proofs/request-565/Modules/**/*.lean`; keep the target and environment fixed.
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
Shared request: https://github.com/the-omega-institute/trureturing-requests/issues/565
Target: request-565
```

流程：fork 当前 `main` → 只编写上述 `Solution.lean` 及可选辅助模块 →
向 **`the-omega-institute/mathesis-contribute:main`** 提交 PR，复制上面的两行正文。
欢迎使用自己的 AI；无需本地安装 Lean。CI 独立检查完整固定命题的证明，
根据实际日志修改并推送到同一个 PR。详见[贡献指南](../../CONTRIBUTING.md)。

You may ask questions, share a proof plan or use `/claim` in
[shared request #565](https://github.com/the-omega-institute/trureturing-requests/issues/565).
Coordination is optional; CI does not require a claim. 共享请求可用于提问、讨论和
自愿认领；无需先认领即可提交证明。

## Exact inputs / 精确输入

- [Target.lean](Target.lean), SHA-256 `5d5cc32a033fb6195cc4c20655cef16b2a36da521421ad5d29865351bd5758b2`.
- [Current author-side proposal](../../preparation/request-565/proposal.json) and [compatibility change record](../../preparation/request-565/compatibility-revision.json). The [original proposal](../../preparation/request-565/history/checker-compatibility-original/proposal.json), [original Target](../../preparation/request-565/history/checker-compatibility-original/Target.lean) and [original independent audit](../../preparation/request-565/history/checker-compatibility-original/audit.json) are preserved byte-for-byte; the [current audit file](../../preparation/request-565/audit.json) now binds the exact revised proposal digest and records its independent whole-source and compatibility-delta review.
- Canonical title/body SHA-256: `e3715b1c598eabd621bec353fead3f9fe32ea9140257c28b8e9f09305ecec835`. Later canonical edits require renewed source review.
- [hanna-note.tex](../../preparation/request-565/sources/hanna-note.tex): v2, Section 3, Theorem 2; Section 2, Lemma 1 and the complete triangular construction proof. SHA-256 `af660481b6cb99024d7a9489053464bde2e1b2ad22324642ec495de9eabda061`.

The preparation proposal and its original history retain their recorded drafting status. The separate current audit supplies source correspondence for the exact revised proposal; the linked original CI evidence supplies elaboration of these target bytes. Protected owner admission remains the authority for readiness, and eventual proof acceptance still needs the independent checker receipt and original credit.

准备提案及其原始历史保留当时的草稿状态记录。当前独立审计给出此修订提案的来源对应判断，所链接的原始 CI 证据证明这些命题字节已经实际编译。可参与状态仍由受保护的维护者准入决定；后续证明接收仍须独立检查器回执并保留原有署名。
