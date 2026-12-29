# [On-Call Handoff] Envoy Cluster Config: gql (envoy)

Previous on-call escalated **Envoy Cluster Config: gql (envoy)** (`SE168`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/envoy/clusters/gql.yaml`
- **Goal:** Ensure **`name: gql_cluster`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/envoy/clusters/gql.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
