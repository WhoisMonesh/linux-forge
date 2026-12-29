# [Staging Promotion Blocker] APISIX Upstream Spec: edge (apisix)

Release automation paused promotion for **APISIX Upstream Spec: edge (apisix)** (`SE279`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/apisix/upstreams/edge.yaml`
- **Validation check:** Expects **`id: edge-up`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/apisix/upstreams/edge.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
