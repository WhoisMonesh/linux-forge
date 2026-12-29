# [Staging Promotion Blocker] GitLab CI Pipeline for lantern

Release automation paused promotion for **GitLab CI Pipeline for lantern** (`CI041`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/gitops/gitlab/lantern/.gitlab-ci.yml`
- **Validation check:** Expects **`test_lantern:`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/gitops/gitlab/lantern/.gitlab-ci.yml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
