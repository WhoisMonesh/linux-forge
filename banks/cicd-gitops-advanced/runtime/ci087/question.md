# [Staging Promotion Blocker] Jenkinsfile Pipeline for flare

Release automation paused promotion for **Jenkinsfile Pipeline for flare** (`CI087`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/gitops/jenkins/flare/Jenkinsfile`
- **Validation check:** Expects **`Build-flare`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/gitops/jenkins/flare/Jenkinsfile` in place.
- Re-verify the updated file contents and ensure no stale value remains.
