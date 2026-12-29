# [Change Request] GitLab CI Pipeline for mercury

Production change ticket **CR-2461** requires bringing **`GitLab CI Pipeline for mercury`** back into baseline compliance.

- **Target config:** `/opt/gitops/gitlab/mercury/.gitlab-ci.yml`
- **Required state:** Must enforce **`test_mercury:`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/gitops/gitlab/mercury/.gitlab-ci.yml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
