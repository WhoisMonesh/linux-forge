# [Compliance Audit Finding] GitLab CI Pipeline for flare

Internal security & reliability review raised finding **AUD-2396** for **GitLab CI Pipeline for flare**.

- **Evidence path:** `/opt/gitops/gitlab/flare/.gitlab-ci.yml`
- **Control requirement:** Configuration must explicitly enforce **`test_flare:`**.

**Acceptance Criteria:**
- Audit `/opt/gitops/gitlab/flare/.gitlab-ci.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
