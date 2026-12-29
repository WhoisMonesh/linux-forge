# [Staging Promotion Blocker] APISIX Upstream Spec: form (apisix)

Release automation paused promotion for **APISIX Upstream Spec: form (apisix)** (`SE288`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/apisix/upstreams/form.yaml`
- **Validation check:** Expects **`id: form-up`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/apisix/upstreams/form.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
