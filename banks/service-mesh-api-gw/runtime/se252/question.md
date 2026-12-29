# [Staging Promotion Blocker] APISIX Upstream Spec: api (apisix)

Release automation paused promotion for **APISIX Upstream Spec: api (apisix)** (`SE252`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/apisix/upstreams/api.yaml`
- **Validation check:** Expects **`id: api-up`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/apisix/upstreams/api.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
