# [Staging Promotion Blocker] GitLab CI Pipeline for theta

Release automation paused promotion for **GitLab CI Pipeline for theta** (`CI007`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/gitops/gitlab/theta/.gitlab-ci.yml`
- **Validation check:** Expects **`test_theta:`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/gitops/gitlab/theta/.gitlab-ci.yml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
