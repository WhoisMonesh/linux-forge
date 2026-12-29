# [Staging Promotion Blocker] APISIX Upstream Spec: gw (apisix)

Release automation paused promotion for **APISIX Upstream Spec: gw (apisix)** (`SE294`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/apisix/upstreams/gw.yaml`
- **Validation check:** Expects **`id: gw-up`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/apisix/upstreams/gw.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
