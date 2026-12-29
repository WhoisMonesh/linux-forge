# [Staging Promotion Blocker] GitLab CI Pipeline for helix

Release automation paused promotion for **GitLab CI Pipeline for helix** (`CI034`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/gitops/gitlab/helix/.gitlab-ci.yml`
- **Validation check:** Expects **`test_helix:`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/gitops/gitlab/helix/.gitlab-ci.yml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
