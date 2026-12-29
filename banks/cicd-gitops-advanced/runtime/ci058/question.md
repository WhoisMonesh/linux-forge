# [Compliance Audit Finding] GitLab CI Pipeline for origin

Internal security & reliability review raised finding **AUD-7503** for **GitLab CI Pipeline for origin**.

- **Evidence path:** `/opt/gitops/gitlab/origin/.gitlab-ci.yml`
- **Control requirement:** Configuration must explicitly enforce **`test_origin:`**.

**Acceptance Criteria:**
- Audit `/opt/gitops/gitlab/origin/.gitlab-ci.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
