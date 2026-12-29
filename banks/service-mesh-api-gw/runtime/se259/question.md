# [On-Call Handoff] APISIX Upstream Spec: bill (apisix)

Previous on-call escalated **APISIX Upstream Spec: bill (apisix)** (`SE259`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/apisix/upstreams/bill.yaml`
- **Goal:** Ensure **`id: bill-up`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/apisix/upstreams/bill.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
