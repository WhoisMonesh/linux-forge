# [On-Call Handoff] Envoy Cluster Config: cli (envoy)

Previous on-call escalated **Envoy Cluster Config: cli (envoy)** (`SE146`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/envoy/clusters/cli.yaml`
- **Goal:** Ensure **`name: cli_cluster`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/envoy/clusters/cli.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
