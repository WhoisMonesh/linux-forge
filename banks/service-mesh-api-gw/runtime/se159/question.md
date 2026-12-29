# [On-Call Handoff] Envoy Cluster Config: fed (envoy)

Previous on-call escalated **Envoy Cluster Config: fed (envoy)** (`SE159`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/envoy/clusters/fed.yaml`
- **Goal:** Ensure **`name: fed_cluster`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/envoy/clusters/fed.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
