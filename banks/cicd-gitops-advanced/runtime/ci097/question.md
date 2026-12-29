# [Staging Promotion Blocker] Jenkinsfile Pipeline for jade

Release automation paused promotion for **Jenkinsfile Pipeline for jade** (`CI097`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/gitops/jenkins/jade/Jenkinsfile`
- **Validation check:** Expects **`Build-jade`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/gitops/jenkins/jade/Jenkinsfile` in place.
- Re-verify the updated file contents and ensure no stale value remains.
