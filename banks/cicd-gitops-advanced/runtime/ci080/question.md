# [Staging Promotion Blocker] Jenkinsfile Pipeline for crown

Release automation paused promotion for **Jenkinsfile Pipeline for crown** (`CI080`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/gitops/jenkins/crown/Jenkinsfile`
- **Validation check:** Expects **`Build-crown`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/gitops/jenkins/crown/Jenkinsfile` in place.
- Re-verify the updated file contents and ensure no stale value remains.
