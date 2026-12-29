# [On-Call Handoff] APISIX Upstream Spec: map (apisix)

Previous on-call escalated **APISIX Upstream Spec: map (apisix)** (`SE308`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/apisix/upstreams/map.yaml`
- **Goal:** Ensure **`id: map-up`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/apisix/upstreams/map.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
