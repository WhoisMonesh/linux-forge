# [Staging Promotion Blocker] Crossplane Resource Claim: cms (xplane)

Release automation paused promotion for **Crossplane Resource Claim: cms (xplane)** (`FI085`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/idp/crossplane/cms.yaml`
- **Validation check:** Expects **`name: cms-db`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/idp/crossplane/cms.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
