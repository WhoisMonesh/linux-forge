# [Change Request] GitLab CI Pipeline for forge

Production change ticket **CR-4834** requires bringing **`GitLab CI Pipeline for forge`** back into baseline compliance.

- **Target config:** `/opt/gitops/gitlab/forge/.gitlab-ci.yml`
- **Required state:** Must enforce **`test_forge:`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/gitops/gitlab/forge/.gitlab-ci.yml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
