# [Staging Promotion Blocker] Kong Declarative Route: gql (kong)

Release automation paused promotion for **Kong Declarative Route: gql (kong)** (`SE230`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/kong/routes/gql.yaml`
- **Validation check:** Expects **`name: gql-svc`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/kong/routes/gql.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
