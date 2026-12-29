# [Staging Promotion Blocker] Jenkinsfile Pipeline for theta

Release automation paused promotion for **Jenkinsfile Pipeline for theta** (`CI067`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/gitops/jenkins/theta/Jenkinsfile`
- **Validation check:** Expects **`Build-theta`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/gitops/jenkins/theta/Jenkinsfile` in place.
- Re-verify the updated file contents and ensure no stale value remains.
