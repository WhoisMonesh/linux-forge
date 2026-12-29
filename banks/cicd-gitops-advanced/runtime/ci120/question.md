# [Staging Promotion Blocker] Jenkinsfile Pipeline for peak

Release automation paused promotion for **Jenkinsfile Pipeline for peak** (`CI120`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/gitops/jenkins/peak/Jenkinsfile`
- **Validation check:** Expects **`Build-peak`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/gitops/jenkins/peak/Jenkinsfile` in place.
- Re-verify the updated file contents and ensure no stale value remains.
