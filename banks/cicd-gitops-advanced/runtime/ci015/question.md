# [Change Request] GitLab CI Pipeline for cipher

Production change ticket **CR-3802** requires bringing **`GitLab CI Pipeline for cipher`** back into baseline compliance.

- **Target config:** `/opt/gitops/gitlab/cipher/.gitlab-ci.yml`
- **Required state:** Must enforce **`test_cipher:`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/gitops/gitlab/cipher/.gitlab-ci.yml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
