# [Staging Promotion Blocker] Jenkinsfile Pipeline for comet

Release automation paused promotion for **Jenkinsfile Pipeline for comet** (`CI078`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/gitops/jenkins/comet/Jenkinsfile`
- **Validation check:** Expects **`Build-comet`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/gitops/jenkins/comet/Jenkinsfile` in place.
- Re-verify the updated file contents and ensure no stale value remains.
