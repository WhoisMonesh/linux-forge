# [Staging Promotion Blocker] FinOps Budget Policy: adm (finops)

Release automation paused promotion for **FinOps Budget Policy: adm (finops)** (`FI250`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/idp/finops/adm.yaml`
- **Validation check:** Expects **`team: adm`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/idp/finops/adm.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
