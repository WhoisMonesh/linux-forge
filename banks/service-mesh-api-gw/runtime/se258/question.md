# [On-Call Handoff] APISIX Upstream Spec: batch (apisix)

Previous on-call escalated **APISIX Upstream Spec: batch (apisix)** (`SE258`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/apisix/upstreams/batch.yaml`
- **Goal:** Ensure **`id: batch-up`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/apisix/upstreams/batch.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
