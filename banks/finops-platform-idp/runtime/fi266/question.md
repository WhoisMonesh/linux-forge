# [Staging Promotion Blocker] FinOps Budget Policy: cdn (finops)

Release automation paused promotion for **FinOps Budget Policy: cdn (finops)** (`FI266`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/idp/finops/cdn.yaml`
- **Validation check:** Expects **`team: cdn`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/idp/finops/cdn.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
