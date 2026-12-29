# [Staging Promotion Blocker] Crossplane Resource Claim: hook (xplane)

Release automation paused promotion for **Crossplane Resource Claim: hook (xplane)** (`FI110`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/idp/crossplane/hook.yaml`
- **Validation check:** Expects **`name: hook-db`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/idp/crossplane/hook.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
