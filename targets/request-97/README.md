# A proper factor of a Pell-prime candidate

Let $r_0=1$, $r_1=2$, and $r_{n+2}=4r_{n+1}-r_n$. Prove that
$1310719$ divides $r_{65536}$, is greater than one and strictly smaller than
$r_{65536}$, and therefore $r_{65536}$ is composite.

The complete fixed Lean statement is in [Target.lean](Target.lean). All four
clauses are required; a modular calculation must be connected to this original
recurrence. The natural subtraction agrees with the positive increasing integer
sequence. The task is to formalize the written result, not to discover a new
counterexample or decide whether infinitely many sequence terms are prime.

Read [Corollary 5 and the certificate](https://github.com/mathesis-papers/a320043-square-values-refutation/blob/21752c11f028c2b5e224b10ee9406c9286b48fe9/books/a320043-square-values-refutation/en/statements.md#candidate-factor)
and coordinate in [shared request #97](https://github.com/the-omega-institute/trureturing-requests/issues/97).
The note is by Haobo Ma and Wenlin Zhang, DOI
[10.5281/zenodo.24058057](https://doi.org/10.5281/zenodo.24058057).
Preserve Greathouse's 2016 stronger exclusion and Andrews's 2019 explicit factor attribution.

Read the current [registry review](../../targets.json) and
[independent source audit](../../preparation/request-97/audit.json) alongside the
fixed statement before starting.

## Participate / 参与

1. [Fork the repository](https://github.com/the-omega-institute/mathesis-contribute/fork)
   from current `main`. Read [Target.lean](Target.lean), the linked source and
   current source audit, and check that no accepted `proofs/request-97/Solution.lean` exists on `main`.
2. Write the full proof in **`proofs/request-97/Solution.lean`**, yourself or with
   your own AI. Start with the declaration below. Optional helpers belong only
   in `proofs/request-97/Modules/**/*.lean`; keep the target and environment fixed.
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
Shared request: https://github.com/the-omega-institute/trureturing-requests/issues/97
Target: request-97
```

流程：fork 当前 `main` → 只编写上述 `Solution.lean` 及可选辅助模块 →
向 **`the-omega-institute/mathesis-contribute:main`** 提交 PR，复制上面的两行正文。
欢迎使用自己的 AI；无需本地安装 Lean。CI 独立检查完整固定命题的证明，
根据实际日志修改并推送到同一个 PR。详见[贡献指南](../../CONTRIBUTING.md)。

You may ask questions, share a proof plan or use `/claim` in
[shared request #97](https://github.com/the-omega-institute/trureturing-requests/issues/97).
Coordination is optional; CI does not require a claim. 共享请求可用于提问、讨论和
自愿认领；无需先认领即可提交证明。

Optional local setup is in the [root guide](../../README.md#optional-local-setup).
