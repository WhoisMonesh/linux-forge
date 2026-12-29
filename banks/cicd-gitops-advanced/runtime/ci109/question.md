# [Staging Promotion Blocker] Jenkinsfile Pipeline for mesh

Release automation paused promotion for **Jenkinsfile Pipeline for mesh** (`CI109`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/gitops/jenkins/mesh/Jenkinsfile`
- **Validation check:** Expects **`Build-mesh`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/gitops/jenkins/mesh/Jenkinsfile` in place.
- Re-verify the updated file contents and ensure no stale value remains.
