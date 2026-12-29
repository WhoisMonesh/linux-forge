# [On-Call Handoff] Envoy Cluster Config: git (envoy)

Previous on-call escalated **Envoy Cluster Config: git (envoy)** (`SE167`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/envoy/clusters/git.yaml`
- **Goal:** Ensure **`name: git_cluster`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/envoy/clusters/git.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
