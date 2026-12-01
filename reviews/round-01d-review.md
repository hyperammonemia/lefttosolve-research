# R01D submission review

R01D obtained an online assignment through the official batch admission endpoint. The executor released it after the first HTTP 502 on the blob write, before reading the object back or using the permitted retry. A later fork read confirmed the expected blob, tree and single-file commit. That read did not establish when the objects first appeared.

R01E can reuse commit `8b8912de45d1d298fbb92d6e74f9857b23bf496d`. Verify a branch and its single-file upstream diff before allocating another assignment.
