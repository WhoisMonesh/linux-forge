# [Staging Promotion Blocker] APISIX Upstream Spec: file (apisix)

Release automation paused promotion for **APISIX Upstream Spec: file (apisix)** (`SE284`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/apisix/upstreams/file.yaml`
- **Validation check:** Expects **`id: file-up`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/apisix/upstreams/file.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
