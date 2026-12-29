# [Compliance Audit Finding] GitLab CI Pipeline for delta

Internal security & reliability review raised finding **AUD-3772** for **GitLab CI Pipeline for delta**.

- **Evidence path:** `/opt/gitops/gitlab/delta/.gitlab-ci.yml`
- **Control requirement:** Configuration must explicitly enforce **`test_delta:`**.

**Acceptance Criteria:**
- Audit `/opt/gitops/gitlab/delta/.gitlab-ci.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
