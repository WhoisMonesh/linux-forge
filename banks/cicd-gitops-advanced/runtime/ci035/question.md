# [Change Request] GitLab CI Pipeline for horizon

Production change ticket **CR-3510** requires bringing **`GitLab CI Pipeline for horizon`** back into baseline compliance.

- **Target config:** `/opt/gitops/gitlab/horizon/.gitlab-ci.yml`
- **Required state:** Must enforce **`test_horizon:`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/gitops/gitlab/horizon/.gitlab-ci.yml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
