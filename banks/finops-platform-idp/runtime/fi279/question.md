# [Staging Promotion Blocker] FinOps Budget Policy: edge (finops)

Release automation paused promotion for **FinOps Budget Policy: edge (finops)** (`FI279`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/idp/finops/edge.yaml`
- **Validation check:** Expects **`team: edge`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/idp/finops/edge.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
