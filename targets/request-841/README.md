# The product order on maximum Boolean families / 最大布尔族的完整乘积序

Status: **ready** in this registry. The [independent source audit](../../preparation/request-841/audit.json) supports this exact revised proposal. [Pinned CI 46297142980](https://github.com/mathesis-papers/contribute/actions/runs/46297142980) elaborated the unchanged target and passed the closed-Prop guard; its [original evidence](../../preparation/target-elaboration-46297142980/README.md) is preserved here. Readiness takes effect through the protected maintainer merge; use the default branch for a proof PR. Target preparation grants no proof receipt, completion or credit.

状态：本注册表中为**可参与证明**。独立来源审计已绑定此修订的精确提案，固定环境 CI 已实际编译未改动的命题并通过 closed-Prop 检查，原始证据已永久保留。准入经受保护的维护者合并生效；提交证明时以默认分支为准。目标准备本身不产生证明回执、完成状态或积分。

## Mathematics and value / 数学与价值

For any finite poset P with maximal elements M, a family of lower sets is Boolean precisely when its complements are nonempty pairwise disjoint upper sets. The maximum family size is |M|. Ordered by inclusion of generated ideals, the maximum families form the product of lower-set lattices J(P_m minus {m}), where P_m consists of points below exactly the maximal element m; the empty-poset product is a singleton.

任意有限偏序集 P 的极大元集记为 M。下集族为布尔反链，当且仅当各成员的补集为非空、两两不交的上集。最大成员数为 |M|；按所生成理想的包含关系排序，所有最大族构成各 J(P_m 去掉 {m}) 的乘积，其中 P_m 是仅在极大元 m 下方的点集。空偏序集对应空乘积的唯一元素。

The result reduces a global family-order question to independent coordinates in smaller posets. It exposes the information missing from a maximum-size bound or an unstructured Catalan count, and applies to every finite distributive lattice through its lower-set representation.

该结构定理将全局族之间的序关系拆成较小偏序集中的独立坐标，提供了单独的基数上界或集合双射无法表达的信息，并可经下集表示推广到任意有限分配格。

## Proof contribution and credit / 证明贡献与署名

Prove the Boolean characterization, attain the sharp maximum and build mutually inverse maps with an explicit order correspondence. Retain empty-poset and empty-component cases. The proposed Lean uses relational inverse maps so no unproved lattice instances are hidden in the target.

贡献者应证明布尔判据、达到最大值的构造，以及互逆映射和完整的包含关系对应；必须保留空偏序集与空分量。草稿使用关系式互逆映射，避免在目标中隐藏尚未证明的格结构实例。

Proposition 4 and its order argument are written by Haobo Ma and Wenlin Zhang. Garber, Goltermann, Horiatakis, König and Gottesman posed the questions; A. C. Li’s Theorem 5.1 already gives the disjoint-upper-set description. The product order must not be advertised as a new proof of the earlier characterization.

书面命题 4 及其序关系论证由 Haobo Ma 与 Wenlin Zhang 给出。问题由 Garber、Goltermann、Horiatakis、König、Gottesman 提出；A. C. Li 的定理 5.1 已给出不交上集刻画，不能将其重复宣传为新的刻画结果。

## Preparation route / 准备路线

Editorial priority: `deep`. A cardinality bound or unordered bijection cannot supply comparison of generated ideals. The complete product-order decomposition preserves and reflects inclusion for maximum Boolean families.

编辑建议：最大基数或集合双射还不能供应生成理想的比较操作；本目标提供完整乘积分解和保序/反映，适用于有限分配格的下集表示。

Prerequisites: Finite-poset downsets and upsets, maximal elements and product orders; Set complements and finite cardinalities, subtypes, inverse maps and order isomorphisms.

数学背景：有限偏序上下集；布尔族与极大元；乘积序同构。Lean 背景：Set补集/交并与有限基数；子类型与逆映射；OrderIso或等价关系式；空乘积。

Effort: A complete classification and order structure; preserve the empty poset and empty product as well as nonempty examples.

工作性质：完整分类与序结构；不是大小界或无序双射，空偏序集是目标的一部分。

Recorded source proof inputs or construction reuse: None recorded in this cohort. These are editorial reuse routes; a complete equivalent proof may supply the same input. They add no CI or admission gate.

首个可核对步骤：先做非空两两不交补上集判据，再按唯一极大元标记最大族，构造下集分量的互逆映射并证明包含关系iff。

记录的依赖只是原文证明输入或构造方法的复用路线，不新增 CI 或准入条件；完整等价证明也可提供同一输入。阶段性引理不能代替整个目标。

## Participate / 参与

1. [Fork the repository](https://github.com/the-omega-institute/mathesis-contribute/fork)
   from current `main`. Read [Target.lean](Target.lean), the linked source and
   current source audit, and check that no accepted `proofs/request-841/Solution.lean` exists on `main`.
2. Write the full proof in **`proofs/request-841/Solution.lean`**, yourself or with
   your own AI. Start with the declaration below. Optional helpers belong only
   in `proofs/request-841/Modules/**/*.lean`; keep the target and environment fixed.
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
Shared request: https://github.com/the-omega-institute/trureturing-requests/issues/841
Target: request-841
```

流程：fork 当前 `main` → 只编写上述 `Solution.lean` 及可选辅助模块 →
向 **`the-omega-institute/mathesis-contribute:main`** 提交 PR，复制上面的两行正文。
欢迎使用自己的 AI；无需本地安装 Lean。CI 独立检查完整固定命题的证明，
根据实际日志修改并推送到同一个 PR。详见[贡献指南](../../CONTRIBUTING.md)。

You may ask questions, share a proof plan or use `/claim` in
[shared request #841](https://github.com/the-omega-institute/trureturing-requests/issues/841).
Coordination is optional; CI does not require a claim. 共享请求可用于提问、讨论和
自愿认领；无需先认领即可提交证明。

## Exact inputs / 精确输入

- [Target.lean](Target.lean), SHA-256 `2fd6147c0ae4c57d7d02c44e1b458726eb362ef89f69b5b4179ded78f6376e7d`.
- [Current author-side proposal](../../preparation/request-841/proposal.json) and [compatibility change record](../../preparation/request-841/compatibility-revision.json). The [original proposal](../../preparation/request-841/history/checker-compatibility-original/proposal.json), [original Target](../../preparation/request-841/history/checker-compatibility-original/Target.lean) and [original independent audit](../../preparation/request-841/history/checker-compatibility-original/audit.json) are preserved byte-for-byte; the [current audit file](../../preparation/request-841/audit.json) now binds the exact revised proposal digest and records its independent whole-source and compatibility-delta review.
- Canonical title/body SHA-256: `97b01cec59397cd1c1cef28a4e8c96c4f71518aaef3d726dc1cae0a9c35a21a0`. Later canonical edits require renewed source review.
- [garber-note.tex](../../preparation/request-841/sources/garber-note.tex): v2, Section 5, Proposition 4 and complete proof; Section 1 equation (1) and generated-ideal convention. SHA-256 `5c426be10d45135e42353cdff583fae0e7de75b7b21ae546d49bc89d09ea467f`.

The preparation proposal and its original history retain their recorded drafting status. The separate current audit supplies source correspondence for the exact revised proposal; the linked original CI evidence supplies elaboration of these target bytes. Protected owner admission remains the authority for readiness, and eventual proof acceptance still needs the independent checker receipt and original credit.

准备提案及其原始历史保留当时的草稿状态记录。当前独立审计给出此修订提案的来源对应判断，所链接的原始 CI 证据证明这些命题字节已经实际编译。可参与状态仍由受保护的维护者准入决定；后续证明接收仍须独立检查器回执并保留原有署名。
