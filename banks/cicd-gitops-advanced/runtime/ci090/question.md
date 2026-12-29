# [Staging Promotion Blocker] Jenkinsfile Pipeline for fusion

Release automation paused promotion for **Jenkinsfile Pipeline for fusion** (`CI090`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/gitops/jenkins/fusion/Jenkinsfile`
- **Validation check:** Expects **`Build-fusion`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/gitops/jenkins/fusion/Jenkinsfile` in place.
- Re-verify the updated file contents and ensure no stale value remains.
