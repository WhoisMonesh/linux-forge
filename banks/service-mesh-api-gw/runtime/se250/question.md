# [Staging Promotion Blocker] APISIX Upstream Spec: adm (apisix)

Release automation paused promotion for **APISIX Upstream Spec: adm (apisix)** (`SE250`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/apisix/upstreams/adm.yaml`
- **Validation check:** Expects **`id: adm-up`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/apisix/upstreams/adm.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
