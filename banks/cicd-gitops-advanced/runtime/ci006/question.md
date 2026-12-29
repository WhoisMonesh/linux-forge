# [Staging Promotion Blocker] GitLab CI Pipeline for zeta

Release automation paused promotion for **GitLab CI Pipeline for zeta** (`CI006`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/gitops/gitlab/zeta/.gitlab-ci.yml`
- **Validation check:** Expects **`test_zeta:`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/gitops/gitlab/zeta/.gitlab-ci.yml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
