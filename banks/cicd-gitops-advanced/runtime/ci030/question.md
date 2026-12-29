# [Staging Promotion Blocker] GitLab CI Pipeline for fusion

Release automation paused promotion for **GitLab CI Pipeline for fusion** (`CI030`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/gitops/gitlab/fusion/.gitlab-ci.yml`
- **Validation check:** Expects **`test_fusion:`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/gitops/gitlab/fusion/.gitlab-ci.yml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
