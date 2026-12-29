# [Staging Promotion Blocker] Crossplane Resource Claim: exp (xplane)

Release automation paused promotion for **Crossplane Resource Claim: exp (xplane)** (`FI096`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/idp/crossplane/exp.yaml`
- **Validation check:** Expects **`name: exp-db`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/idp/crossplane/exp.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
