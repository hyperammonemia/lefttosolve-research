# R01B protocol audit

The fork API identified the existing fork and its upstream parent. The recovery uses that fork. The local upstream checkout is shallow and sparse, with the tools and data directories selected.

In the audited reference client at `67da1d24f06e4836200f305c24188df726da750c`, `next` calls `batch_auto_send`. When a queue is due, this reaches `send`, which pushes with a lease-qualified force option. A named request directly to the documented desk endpoint avoids that path. The official local checker can be run independently.

The release manifest lists the Windows Lean tar.zst at 583557483 bytes with SHA-256 `f63029c0e1e6daed0f4807481b6fcd8f8b77fbce6d63f205c7f9191072387a7a`. Elan installed Lean in the original setup process. The formal-conjectures checkout pins Mathlib at `0df444a360eaa60ab8c11dca51a86af692955474`.

The pinned calculus library uses `∞` for smoothness and `ω` for analyticity. Its top differentiability index is `ω`. The statement therefore calls for `ContDiffOn ℝ ∞` in both directions. [Mathlib definitions](https://github.com/leanprover-community/mathlib4/blob/0df444a360eaa60ab8c11dca51a86af692955474/Mathlib/Analysis/Calculus/ContDiff/Defs.lean)
