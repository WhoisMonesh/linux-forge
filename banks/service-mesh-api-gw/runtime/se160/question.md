# [On-Call Handoff] Envoy Cluster Config: file (envoy)

Previous on-call escalated **Envoy Cluster Config: file (envoy)** (`SE160`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/envoy/clusters/file.yaml`
- **Goal:** Ensure **`name: file_cluster`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/envoy/clusters/file.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
