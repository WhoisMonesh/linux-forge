# [Staging Promotion Blocker] GitHub Actions Workflow: backup-verify

Release automation paused promotion for **GitHub Actions Workflow: backup-verify** (`O068`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/cicd/.github/workflows/backup-verify.yml`
- **Validation check:** Expects **`name: backup-verify`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/cicd/.github/workflows/backup-verify.yml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
