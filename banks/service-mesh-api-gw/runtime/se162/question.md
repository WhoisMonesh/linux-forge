# [On-Call Handoff] Envoy Cluster Config: flag (envoy)

Previous on-call escalated **Envoy Cluster Config: flag (envoy)** (`SE162`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/envoy/clusters/flag.yaml`
- **Goal:** Ensure **`name: flag_cluster`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/envoy/clusters/flag.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
