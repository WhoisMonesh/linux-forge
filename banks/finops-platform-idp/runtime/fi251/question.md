# [Staging Promotion Blocker] FinOps Budget Policy: alert (finops)

Release automation paused promotion for **FinOps Budget Policy: alert (finops)** (`FI251`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/idp/finops/alert.yaml`
- **Validation check:** Expects **`team: alert`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/idp/finops/alert.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
