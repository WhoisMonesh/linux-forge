# [Staging Promotion Blocker] Crossplane Resource Claim: gql (xplane)

Release automation paused promotion for **Crossplane Resource Claim: gql (xplane)** (`FI106`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/idp/crossplane/gql.yaml`
- **Validation check:** Expects **`name: gql-db`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/idp/crossplane/gql.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
