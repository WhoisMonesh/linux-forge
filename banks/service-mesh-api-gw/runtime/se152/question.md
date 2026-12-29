# [On-Call Handoff] Envoy Cluster Config: db (envoy)

Previous on-call escalated **Envoy Cluster Config: db (envoy)** (`SE152`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/envoy/clusters/db.yaml`
- **Goal:** Ensure **`name: db_cluster`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/envoy/clusters/db.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
