# [Staging Promotion Blocker] Crossplane Resource Claim: git (xplane)

Release automation paused promotion for **Crossplane Resource Claim: git (xplane)** (`FI105`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/idp/crossplane/git.yaml`
- **Validation check:** Expects **`name: git-db`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/idp/crossplane/git.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
