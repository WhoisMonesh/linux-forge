# [On-Call Handoff] APISIX Upstream Spec: calc (apisix)

Previous on-call escalated **APISIX Upstream Spec: calc (apisix)** (`SE264`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/apisix/upstreams/calc.yaml`
- **Goal:** Ensure **`id: calc-up`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/apisix/upstreams/calc.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
