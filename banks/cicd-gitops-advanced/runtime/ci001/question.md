# [Compliance Audit Finding] GitLab CI Pipeline for alpha

Internal security & reliability review raised finding **AUD-6578** for **GitLab CI Pipeline for alpha**.

- **Evidence path:** `/opt/gitops/gitlab/alpha/.gitlab-ci.yml`
- **Control requirement:** Configuration must explicitly enforce **`test_alpha:`**.

**Acceptance Criteria:**
- Audit `/opt/gitops/gitlab/alpha/.gitlab-ci.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
