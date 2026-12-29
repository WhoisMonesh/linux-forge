# [Compliance Audit Finding] GitLab CI Pipeline for granite

Internal security & reliability review raised finding **AUD-3383** for **GitLab CI Pipeline for granite**.

- **Evidence path:** `/opt/gitops/gitlab/granite/.gitlab-ci.yml`
- **Control requirement:** Configuration must explicitly enforce **`test_granite:`**.

**Acceptance Criteria:**
- Audit `/opt/gitops/gitlab/granite/.gitlab-ci.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
