# [Staging Promotion Blocker] Envoy Cluster Config: inv (envoy)

Release automation paused promotion for **Envoy Cluster Config: inv (envoy)** (`SE178`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/envoy/clusters/inv.yaml`
- **Validation check:** Expects **`name: inv_cluster`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/envoy/clusters/inv.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
