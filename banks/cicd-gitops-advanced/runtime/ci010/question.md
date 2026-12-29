# [Staging Promotion Blocker] GitLab CI Pipeline for atlas

Release automation paused promotion for **GitLab CI Pipeline for atlas** (`CI010`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/gitops/gitlab/atlas/.gitlab-ci.yml`
- **Validation check:** Expects **`test_atlas:`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/gitops/gitlab/atlas/.gitlab-ci.yml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
