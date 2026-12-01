# Bi-Lipschitz mappings

Piotr Hajłasz asks whether a bi-Lipschitz map on a closed Euclidean ball admits a bi-Lipschitz replacement with the same boundary values and a smooth diffeomorphic restriction on some nonempty open subset of the interior. [MathOverflow 440895](https://mathoverflow.net/questions/440895)

The Lean statement quantifies over positive dimensions. The two metric inequalities express bi-Lipschitzness onto the image. An open partial homeomorphism supplies the open source and target, and both directions must be smooth there.

The pinned local checker accepted the translation for human review. Both pushes to the submission fork failed before a pull request could be opened. [Checked source](statement-snapshot.lean) · [Local verdict](verdict.json)

The R01C attempt stopped at the Desk lease request after two HTTP 429 responses. [Submission handover](../../handovers/round-01c-handover.md)

R01D received a batch lease. A GitHub blob write returned HTTP 502 and the executor released the lease before opening a PR. [R01D handover](../../handovers/round-01d-handover.md)

R01E verified the accepted single-file commit. GitHub returned HTTP 422 when creating both candidate branch refs. Final reads returned 404 for both. No PR was opened or Desk assignment requested. [R01E handover](../../handovers/round-01e-handover.md)

R02 verified the accepted statement hash. The problem is parked pending fork write recovery after read-only checks found no conflicting branch name or missing push permission. [R01E review](../../reviews/round-01e-review.md)
