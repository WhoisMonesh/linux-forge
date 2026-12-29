# [Staging Promotion Blocker] FinOps Budget Policy: gql (finops)

Release automation paused promotion for **FinOps Budget Policy: gql (finops)** (`FI292`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/idp/finops/gql.yaml`
- **Validation check:** Expects **`team: gql`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/idp/finops/gql.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
