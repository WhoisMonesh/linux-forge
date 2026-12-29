# [Staging Promotion Blocker] Envoy Cluster Config: adm (envoy)

Release automation paused promotion for **Envoy Cluster Config: adm (envoy)** (`SE126`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/envoy/clusters/adm.yaml`
- **Validation check:** Expects **`name: adm_cluster`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/envoy/clusters/adm.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
