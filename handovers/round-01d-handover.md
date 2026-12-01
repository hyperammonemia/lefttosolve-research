# R01D submission stopped before branch creation

No submission branch, commit or PR was created. GitHub returned HTTP 502 on POST /git/blobs. The executor exited on the first error and released the online lease before checking the blob. This fell short of the two-error cutoff. A subsequent read found the expected 1,245-byte blob on the fork. It could have predated the POST. The single authorized Desk allocation was already spent.

## Checks and requests

- Local accepted statement passed byte checks for length, LF, zero double quotes, SHA-256 `c2a66a815485a9e112a1cb64f65f9257cb95a0b990fe80b16dfe0831ad97d4e2` and Git blob `b798af47b207a9f2839f7528589fb93a0e5dadc3`. The existing checker verdict was accepted.
- Pending submissions and open rejections were empty. Earliest competition was empty. The problem was unformalized. GitHub returned zero matching open titles with a complete search and HTTP 404 for the upstream file.
- Targeted batch allocation returned HTTP 200 at 19:19:30 UTC on 2026-12-01. Problem and path matched. Headers included Cache-Control no-store and JSON content type. Retry-After was absent.
- Fork main was `938111cf712f92d0396aaeb853f8318828eaf97d`, with tree `72a6074b39e60f597598a484b433bdafc26f4432`. Execution ended at the blob write before any tree write, branch creation, comparison or PR call. The Contents fallback applied only to a tree-write failure.
- Lease release with reason other returned HTTP 200 and ok=true at 19:19:57 UTC. There was one allocation and one release.
- Local submission checkout remained on main, ahead one and behind one relative to its tracking ref. The accepted statement remained untracked. Tracked files were clean, and C had 27.94 GiB free.
