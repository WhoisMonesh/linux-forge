# [Staging Promotion Blocker] Jenkinsfile Pipeline for kernel

Release automation paused promotion for **Jenkinsfile Pipeline for kernel** (`CI099`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/gitops/jenkins/kernel/Jenkinsfile`
- **Validation check:** Expects **`Build-kernel`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/gitops/jenkins/kernel/Jenkinsfile` in place.
- Re-verify the updated file contents and ensure no stale value remains.
