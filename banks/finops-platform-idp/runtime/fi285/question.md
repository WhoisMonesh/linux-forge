# [Staging Promotion Blocker] FinOps Budget Policy: fin (finops)

Release automation paused promotion for **FinOps Budget Policy: fin (finops)** (`FI285`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/idp/finops/fin.yaml`
- **Validation check:** Expects **`team: fin`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/idp/finops/fin.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
