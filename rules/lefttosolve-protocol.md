Use the pinned verifier, check open submissions before leasing, and submit only after an accepted local verdict. See [platform protocol](https://lefttosolve.com/join.txt).

For a named assignment, the desk API accepts the problem ID directly. The reference client's next command may send an older batch. Confirm the fork's remote ref after a push error. Release a lease as submitted only after confirming the pull request.

## R01D batch admission

At OPEN_CAP = 55,000 the Desk admits a batch client with waiting equal to zero. The queue_full handler supplies no Retry-After header. Record actual headers and stop on the first Desk 429. A Desk 503 with Retry-After of 60 seconds permits one delayed retry under the written spec. Space GitHub calls by 2–3 seconds. For a transient GitHub queue timeout, honor Retry-After or wait 30 seconds when absent, with one retry at most. Stop if Retry-After exceeds 60 seconds. Check for existing side effects before repeating a write.

Reuse the highest verified Git object. Prepare the fork branch and verify the upstream single-file diff before calling the Desk. After a GitHub 5xx, 429 or timeout on a write, wait three seconds and read the target back. Continue if it already matches. Otherwise honor Retry-After up to 60 seconds and stop for a longer delay. Without that header, wait 15 seconds for a 5xx or timeout, or 30 seconds for a 429. Retry once and check the target again.
