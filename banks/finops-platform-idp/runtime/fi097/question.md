# [Staging Promotion Blocker] Crossplane Resource Claim: fed (xplane)

Release automation paused promotion for **Crossplane Resource Claim: fed (xplane)** (`FI097`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/idp/crossplane/fed.yaml`
- **Validation check:** Expects **`name: fed-db`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/idp/crossplane/fed.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
