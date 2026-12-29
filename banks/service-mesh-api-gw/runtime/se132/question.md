# [On-Call Handoff] Envoy Cluster Config: auto (envoy)

Previous on-call escalated **Envoy Cluster Config: auto (envoy)** (`SE132`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/envoy/clusters/auto.yaml`
- **Goal:** Ensure **`name: auto_cluster`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/envoy/clusters/auto.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
