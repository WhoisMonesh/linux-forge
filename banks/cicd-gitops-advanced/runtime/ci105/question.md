# [Staging Promotion Blocker] Jenkinsfile Pipeline for lunar

Release automation paused promotion for **Jenkinsfile Pipeline for lunar** (`CI105`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/gitops/jenkins/lunar/Jenkinsfile`
- **Validation check:** Expects **`Build-lunar`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/gitops/jenkins/lunar/Jenkinsfile` in place.
- Re-verify the updated file contents and ensure no stale value remains.
