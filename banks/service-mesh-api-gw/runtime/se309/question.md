# [On-Call Handoff] APISIX Upstream Spec: mesh (apisix)

Previous on-call escalated **APISIX Upstream Spec: mesh (apisix)** (`SE309`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/apisix/upstreams/mesh.yaml`
- **Goal:** Ensure **`id: mesh-up`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/apisix/upstreams/mesh.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
