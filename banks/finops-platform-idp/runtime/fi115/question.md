# [Staging Promotion Blocker] Crossplane Resource Claim: ing (xplane)

Release automation paused promotion for **Crossplane Resource Claim: ing (xplane)** (`FI115`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/idp/crossplane/ing.yaml`
- **Validation check:** Expects **`name: ing-db`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/idp/crossplane/ing.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
