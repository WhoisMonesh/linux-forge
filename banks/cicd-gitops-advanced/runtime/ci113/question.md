# [Staging Promotion Blocker] Jenkinsfile Pipeline for node

Release automation paused promotion for **Jenkinsfile Pipeline for node** (`CI113`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/gitops/jenkins/node/Jenkinsfile`
- **Validation check:** Expects **`Build-node`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/gitops/jenkins/node/Jenkinsfile` in place.
- Re-verify the updated file contents and ensure no stale value remains.
