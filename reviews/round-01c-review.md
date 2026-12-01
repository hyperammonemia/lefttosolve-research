# R01C admission review

R01C stopped after two Desk 429 responses. The second identified queue_full. R01C did not capture the first response headers. The translation and pinned verdict passed review.

Upstream `app/api/desk/next/route.ts` lines 26–32 and 87–116 set a 55,000 open-PR threshold and admit batch clients with zero waiting submissions. The R01C request omitted the batch parameter. The reference client enables batching in `tools/oma.sh` line 260 and adds the parameter at line 500. The reference client takes precedence under join.txt lines 7–8.

In `lib/desk.ts` lines 4–14 the queue response has no application-supplied Retry-After header. The unavailable response specifies 60 seconds. R01D requires one targeted batch request after fresh competition and queue checks.
