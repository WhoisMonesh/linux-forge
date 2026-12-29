# [Staging Promotion Blocker] Crossplane Resource Claim: calc (xplane)

Release automation paused promotion for **Crossplane Resource Claim: calc (xplane)** (`FI078`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/idp/crossplane/calc.yaml`
- **Validation check:** Expects **`name: calc-db`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/idp/crossplane/calc.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
