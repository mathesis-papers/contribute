# Glaisher’s binomial congruence modulo a prime cube / Glaisher素数立方二项式同余

Status: **ready** in this registry. The [independent source audit](../../preparation/request-581/audit.json) supports this exact revised proposal. [Pinned CI 46297142980](https://github.com/mathesis-papers/contribute/actions/runs/46297142980) elaborated the unchanged target and passed the closed-Prop guard; its [original evidence](../../preparation/target-elaboration-46297142980/README.md) is preserved here. Readiness takes effect through the protected maintainer merge; use the default branch for a proof PR. Target preparation grants no proof receipt, completion or credit.

状态：本注册表中为**可参与证明**。独立来源审计已绑定此修订的精确提案，固定环境 CI 已实际编译未改动的命题并通过 closed-Prop 检查，原始证据已永久保留。准入经受保护的维护者合并生效；提交证明时以默认分支为准。目标准备本身不产生证明回执、完成状态或积分。

## Mathematics and value / 数学与价值

For every positive integer n and prime p≥5, binom(np,p)≡n modulo p³, including p dividing n. This is a congruence, so equality of the least nonnegative remainder with the integer n needs the additional range n<p³.

对每个正整数 n 和素数 p≥5，均有 binom(np,p)≡n（模 p³），其中包含 p 整除 n 的情形。这是同余断言；若要最小非负余数与整数 n 本身相等，还必须要求 n<p³。

The remainder-range observation produces many exceptional primes but cannot exclude larger ones. Glaisher’s congruence supplies exactly that exclusion and is the arithmetic input for exact counts and sharp prime-cube thresholds.

仅用余数范围能构造许多异常素数，却无法排除更大的素数。Glaisher 同余恰好提供这种排除，是精确计数与尖锐素数立方阈值的核心算术输入。

## Proof contribution and credit / 证明贡献与署名

Formalize the all-n prime-cube congruence, retaining nonunit n. Reuse existing binomial and modular arithmetic infrastructure; a proof only modulo p or one dividing by n would leave the requested statement incomplete.

形式化对全部正整数 n 成立的素数立方同余，保留 n 在模 p 下不可逆的情形。可复用二项式和模运算库；只证明模 p 版本或在证明中除以 n 均不足以覆盖目标。

This is Glaisher’s 1900 theorem, reproved self-containedly by Haobo Ma and Wenlin Zhang in Lemma 2. Straub’s 2011 account records the attribution and stronger Ljunggren context. T. D. Noe posed the later sequence growth observation; no new theorem priority is claimed.

这是 Glaisher 于 1900 年已证明的定理，Haobo Ma 与 Wenlin Zhang 在引理 2 中给出自足重证；Straub 的 2011 年文章记录其归属和 Ljunggren 推广背景。后来的数列增长观察由 T. D. Noe 提出，不主张新的定理优先权。

## Preparation route / 准备路线

Editorial priority: `deep`. Glaisher's classical prime-cube congruence supplies the nontrivial large-prime direction in the exact remainder classification. The inspected weaker growth theorem uses only the remainder range and cannot supply it.

编辑建议：原文精确余数分类的非平凡大素数方向依赖此经典同余；既有弱增长定理仅用余数范围，不能供应它。

Prerequisites: Harmonic-sum congruences modulo primes and prime squares; Modular units, coprime denominators, binomial products and control of higher terms.

数学背景：Wilson之外的调和和同余；模p和模p²的单位运算；二项式乘积。Lean 背景：ZMod/局部模单位；分母互素与同余提升；有限乘积的高次项控制。

Effort: A complete classical congruence with substantial modular infrastructure; do not divide by n or reduce the conclusion to modulus p.

工作性质：经典完整同余；短书面证明需要较多模算术结构，不能除以n或只证明模p。

Recorded source proof inputs or construction reuse: None recorded in this cohort. These are editorial reuse routes; a complete equivalent proof may supply the same input. They add no CI or admission gate.

首个可核对步骤：先在模p的单位中做倒数平方和，再提升调和和到模p²，最后截断二项式乘积到模p³并保留p|n。

记录的依赖只是原文证明输入或构造方法的复用路线，不新增 CI 或准入条件；完整等价证明也可提供同一输入。阶段性引理不能代替整个目标。

## Participate / 参与

1. [Fork the repository](https://github.com/the-omega-institute/mathesis-contribute/fork)
   from current `main`. Read [Target.lean](Target.lean), the linked source and
   current source audit, and check that no accepted `proofs/request-581/Solution.lean` exists on `main`.
2. Write the full proof in **`proofs/request-581/Solution.lean`**, yourself or with
   your own AI. Start with the declaration below. Optional helpers belong only
   in `proofs/request-581/Modules/**/*.lean`; keep the target and environment fixed.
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
Shared request: https://github.com/the-omega-institute/trureturing-requests/issues/581
Target: request-581
```

流程：fork 当前 `main` → 只编写上述 `Solution.lean` 及可选辅助模块 →
向 **`the-omega-institute/mathesis-contribute:main`** 提交 PR，复制上面的两行正文。
欢迎使用自己的 AI；无需本地安装 Lean。CI 独立检查完整固定命题的证明，
根据实际日志修改并推送到同一个 PR。详见[贡献指南](../../CONTRIBUTING.md)。

You may ask questions, share a proof plan or use `/claim` in
[shared request #581](https://github.com/the-omega-institute/trureturing-requests/issues/581).
Coordination is optional; CI does not require a claim. 共享请求可用于提问、讨论和
自愿认领；无需先认领即可提交证明。

## Exact inputs / 精确输入

- [Target.lean](Target.lean), SHA-256 `f0836a78c143663ec6ded4fc79dd3df590308d5ebbe0abfc6f6f3d90f592bf0b`.
- [Current author-side proposal](../../preparation/request-581/proposal.json) and [compatibility change record](../../preparation/request-581/compatibility-revision.json). The [original proposal](../../preparation/request-581/history/checker-compatibility-original/proposal.json), [original Target](../../preparation/request-581/history/checker-compatibility-original/Target.lean) and [original independent audit](../../preparation/request-581/history/checker-compatibility-original/audit.json) are preserved byte-for-byte; the [current audit file](../../preparation/request-581/audit.json) now binds the exact revised proposal digest and records its independent whole-source and compatibility-delta review.
- Canonical title/body SHA-256: `2971ae0c01d34148dcfe1379a5a449b76180f143298310004c706a4952892ff9`. Later canonical edits require renewed source review.
- [noe-note.tex](../../preparation/request-581/sources/noe-note.tex): v2, Section 2, Lemma 2 (Glaisher) and complete self-contained proof; Section 1 explains congruence versus literal remainder. SHA-256 `42efb1aba884102f83438652705a44b0cf7dc73db4c955561010a0f912d0ae73`.

The preparation proposal and its original history retain their recorded drafting status. The separate current audit supplies source correspondence for the exact revised proposal; the linked original CI evidence supplies elaboration of these target bytes. Protected owner admission remains the authority for readiness, and eventual proof acceptance still needs the independent checker receipt and original credit.

准备提案及其原始历史保留当时的草稿状态记录。当前独立审计给出此修订提案的来源对应判断，所链接的原始 CI 证据证明这些命题字节已经实际编译。可参与状态仍由受保护的维护者准入决定；后续证明接收仍须独立检查器回执并保留原有署名。
