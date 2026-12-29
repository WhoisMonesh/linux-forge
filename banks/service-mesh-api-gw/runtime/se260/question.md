# [On-Call Handoff] APISIX Upstream Spec: blob (apisix)

Previous on-call escalated **APISIX Upstream Spec: blob (apisix)** (`SE260`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/apisix/upstreams/blob.yaml`
- **Goal:** Ensure **`id: blob-up`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/apisix/upstreams/blob.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
