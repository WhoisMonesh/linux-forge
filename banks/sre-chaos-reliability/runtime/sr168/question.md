# [Staging Promotion Blocker] Error Budget Policy: gql (slo)

Release automation paused promotion for **Error Budget Policy: gql (slo)** (`SR168`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/sre/budgets/gql.yaml`
- **Validation check:** Expects **`service: gql`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/sre/budgets/gql.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
