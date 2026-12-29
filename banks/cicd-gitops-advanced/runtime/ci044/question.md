# [Compliance Audit Finding] GitLab CI Pipeline for lens

Internal security & reliability review raised finding **AUD-3661** for **GitLab CI Pipeline for lens**.

- **Evidence path:** `/opt/gitops/gitlab/lens/.gitlab-ci.yml`
- **Control requirement:** Configuration must explicitly enforce **`test_lens:`**.

**Acceptance Criteria:**
- Audit `/opt/gitops/gitlab/lens/.gitlab-ci.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
