# [Change Request] GitLab CI Pipeline for harbor

Production change ticket **CR-6645** requires bringing **`GitLab CI Pipeline for harbor`** back into baseline compliance.

- **Target config:** `/opt/gitops/gitlab/harbor/.gitlab-ci.yml`
- **Required state:** Must enforce **`test_harbor:`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/gitops/gitlab/harbor/.gitlab-ci.yml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
