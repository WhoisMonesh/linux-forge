# [Change Request] GitLab CI Pipeline for onyx

Production change ticket **CR-2623** requires bringing **`GitLab CI Pipeline for onyx`** back into baseline compliance.

- **Target config:** `/opt/gitops/gitlab/onyx/.gitlab-ci.yml`
- **Required state:** Must enforce **`test_onyx:`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/gitops/gitlab/onyx/.gitlab-ci.yml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
