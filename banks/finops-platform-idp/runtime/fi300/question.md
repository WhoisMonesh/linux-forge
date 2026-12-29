# [Staging Promotion Blocker] FinOps Budget Policy: img (finops)

Release automation paused promotion for **FinOps Budget Policy: img (finops)** (`FI300`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/idp/finops/img.yaml`
- **Validation check:** Expects **`team: img`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/idp/finops/img.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
