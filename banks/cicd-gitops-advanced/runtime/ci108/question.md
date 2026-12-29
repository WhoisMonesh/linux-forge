# [Staging Promotion Blocker] Jenkinsfile Pipeline for mercury

Release automation paused promotion for **Jenkinsfile Pipeline for mercury** (`CI108`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/gitops/jenkins/mercury/Jenkinsfile`
- **Validation check:** Expects **`Build-mercury`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/gitops/jenkins/mercury/Jenkinsfile` in place.
- Re-verify the updated file contents and ensure no stale value remains.
