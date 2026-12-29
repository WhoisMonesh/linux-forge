# [Staging Promotion Blocker] Crossplane Resource Claim: core (xplane)

Release automation paused promotion for **Crossplane Resource Claim: core (xplane)** (`FI086`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/idp/crossplane/core.yaml`
- **Validation check:** Expects **`name: core-db`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/idp/crossplane/core.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
