# [Staging Promotion Blocker] GitLab CI Pipeline for crown

Release automation paused promotion for **GitLab CI Pipeline for crown** (`CI020`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/gitops/gitlab/crown/.gitlab-ci.yml`
- **Validation check:** Expects **`test_crown:`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/gitops/gitlab/crown/.gitlab-ci.yml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
