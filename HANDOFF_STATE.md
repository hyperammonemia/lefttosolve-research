# R01E submission blocked at fork branch creation

GitHub rejected the target ref write and both fallback ref writes on 2026-12-01 UTC. Neither candidate branch exists. No PR was opened. The final upstream title search at 19:32:56 UTC was complete and found zero open matches.

| UTC | Candidate fork branch | Requested commit | Write | Readback |
| --- | --- | --- | --- | --- |
| 19:31:12 | `oma/batch-20261201-193104-34d9` | `8b8912de45d1d298fbb92d6e74f9857b23bf496d` | HTTP 422 | HTTP 404 |
| 19:31:28 | `oma/batch-20261201-193120-8ebf` | `938111cf712f92d0396aaeb853f8318828eaf97d` | HTTP 422 | HTTP 404 |
| 19:32:27 | `oma/batch-20261201-193120-8ebf` | `938111cf712f92d0396aaeb853f8318828eaf97d` | HTTP 422, `Reference update failed` | HTTP 404 |

Each write was followed by a ref read after at least three seconds. Between fallback attempts, the fork still reported push and admin permissions, its main ref still pointed to the requested baseline and the fallback ref returned 404. All three writes lacked Retry-After. No HTTP 429, 5xx or timeout occurred. The final error supplied no underlying cause.

The Desk snapshot at 19:30:04 UTC showed zero waiting submissions, zero open rejections and an empty earliest map. The problem remained unformalized. Both initial upstream PR searches returned complete, empty results. The upstream file returned 404.

The original fork commit matched its expected parent, tree `e0bd22f288847b497e818abd80070aa3639ced3f` and message `[batch] 1 files`. Its diff added exactly `statements/mo-440895.lean`, blob `b798af47b207a9f2839f7528589fb93a0e5dadc3`. The local file contained 1,245 bytes with LF line endings and zero double quotes. SHA-256 was `c2a66a815485a9e112a1cb64f65f9257cb95a0b990fe80b16dfe0831ad97d4e2`. The existing checker verdict was accepted.

Both branch comparisons required a readable branch, so neither ran. No Contents API write, Desk allocation, release, PR creation or PR inspection took place. There is no PR number or release receipt. The submission checkout had zero tracked changes and retained the original untracked statement. C had 27.93 GiB free at preflight and 27.94 GiB at the post-attempt check. No compilation or commit reconstruction was needed.
