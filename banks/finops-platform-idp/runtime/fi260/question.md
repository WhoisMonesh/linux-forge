# [Staging Promotion Blocker] FinOps Budget Policy: blob (finops)

Release automation paused promotion for **FinOps Budget Policy: blob (finops)** (`FI260`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/idp/finops/blob.yaml`
- **Validation check:** Expects **`team: blob`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/idp/finops/blob.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
