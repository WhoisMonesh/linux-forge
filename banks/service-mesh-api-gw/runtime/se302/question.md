# [On-Call Handoff] APISIX Upstream Spec: inv (apisix)

Previous on-call escalated **APISIX Upstream Spec: inv (apisix)** (`SE302`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/apisix/upstreams/inv.yaml`
- **Goal:** Ensure **`id: inv-up`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/apisix/upstreams/inv.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
