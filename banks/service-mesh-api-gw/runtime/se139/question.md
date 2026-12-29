# [Staging Promotion Blocker] Envoy Cluster Config: cache (envoy)

Release automation paused promotion for **Envoy Cluster Config: cache (envoy)** (`SE139`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/envoy/clusters/cache.yaml`
- **Validation check:** Expects **`name: cache_cluster`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/envoy/clusters/cache.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
