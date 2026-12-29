# [Staging Promotion Blocker] GitLab CI Pipeline for fiber

Release automation paused promotion for **GitLab CI Pipeline for fiber** (`CI026`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/gitops/gitlab/fiber/.gitlab-ci.yml`
- **Validation check:** Expects **`test_fiber:`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/gitops/gitlab/fiber/.gitlab-ci.yml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
