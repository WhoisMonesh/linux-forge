# [Change Request] GitLab CI Pipeline for lunar

Production change ticket **CR-9084** requires bringing **`GitLab CI Pipeline for lunar`** back into baseline compliance.

- **Target config:** `/opt/gitops/gitlab/lunar/.gitlab-ci.yml`
- **Required state:** Must enforce **`test_lunar:`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/gitops/gitlab/lunar/.gitlab-ci.yml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
