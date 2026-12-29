# [Staging Promotion Blocker] FinOps Budget Policy: file (finops)

Release automation paused promotion for **FinOps Budget Policy: file (finops)** (`FI284`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/idp/finops/file.yaml`
- **Validation check:** Expects **`team: file`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/idp/finops/file.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
