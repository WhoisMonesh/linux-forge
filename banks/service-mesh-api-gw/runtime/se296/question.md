# [Staging Promotion Blocker] APISIX Upstream Spec: hook (apisix)

Release automation paused promotion for **APISIX Upstream Spec: hook (apisix)** (`SE296`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/apisix/upstreams/hook.yaml`
- **Validation check:** Expects **`id: hook-up`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/apisix/upstreams/hook.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
