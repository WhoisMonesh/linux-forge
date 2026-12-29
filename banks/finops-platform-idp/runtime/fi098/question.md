# [Staging Promotion Blocker] Crossplane Resource Claim: file (xplane)

Release automation paused promotion for **Crossplane Resource Claim: file (xplane)** (`FI098`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/idp/crossplane/file.yaml`
- **Validation check:** Expects **`name: file-db`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/idp/crossplane/file.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
