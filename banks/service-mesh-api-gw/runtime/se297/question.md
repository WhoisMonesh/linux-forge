# [Staging Promotion Blocker] APISIX Upstream Spec: hr (apisix)

Release automation paused promotion for **APISIX Upstream Spec: hr (apisix)** (`SE297`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/apisix/upstreams/hr.yaml`
- **Validation check:** Expects **`id: hr-up`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/apisix/upstreams/hr.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
