# [Change Request] GitLab CI Pipeline for nova

Production change ticket **CR-9481** requires bringing **`GitLab CI Pipeline for nova`** back into baseline compliance.

- **Target config:** `/opt/gitops/gitlab/nova/.gitlab-ci.yml`
- **Required state:** Must enforce **`test_nova:`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/gitops/gitlab/nova/.gitlab-ci.yml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
