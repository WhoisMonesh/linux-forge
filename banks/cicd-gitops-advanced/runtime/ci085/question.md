# [Staging Promotion Blocker] Jenkinsfile Pipeline for falcon

Release automation paused promotion for **Jenkinsfile Pipeline for falcon** (`CI085`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/gitops/jenkins/falcon/Jenkinsfile`
- **Validation check:** Expects **`Build-falcon`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/gitops/jenkins/falcon/Jenkinsfile` in place.
- Re-verify the updated file contents and ensure no stale value remains.
