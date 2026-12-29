# [Compliance Audit Finding] GitLab CI Pipeline for orbit

Internal security & reliability review raised finding **AUD-1104** for **GitLab CI Pipeline for orbit**.

- **Evidence path:** `/opt/gitops/gitlab/orbit/.gitlab-ci.yml`
- **Control requirement:** Configuration must explicitly enforce **`test_orbit:`**.

**Acceptance Criteria:**
- Audit `/opt/gitops/gitlab/orbit/.gitlab-ci.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
