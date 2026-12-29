# [Staging Promotion Blocker] APISIX Upstream Spec: gql (apisix)

Release automation paused promotion for **APISIX Upstream Spec: gql (apisix)** (`SE292`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/apisix/upstreams/gql.yaml`
- **Validation check:** Expects **`id: gql-up`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/apisix/upstreams/gql.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
