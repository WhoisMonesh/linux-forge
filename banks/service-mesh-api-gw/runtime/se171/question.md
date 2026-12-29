# [Staging Promotion Blocker] Envoy Cluster Config: ha (envoy)

Release automation paused promotion for **Envoy Cluster Config: ha (envoy)** (`SE171`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/envoy/clusters/ha.yaml`
- **Validation check:** Expects **`name: ha_cluster`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/envoy/clusters/ha.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
