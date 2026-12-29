# [Compliance Audit Finding] GitLab CI Pipeline for meadow

Internal security & reliability review raised finding **AUD-8390** for **GitLab CI Pipeline for meadow**.

- **Evidence path:** `/opt/gitops/gitlab/meadow/.gitlab-ci.yml`
- **Control requirement:** Configuration must explicitly enforce **`test_meadow:`**.

**Acceptance Criteria:**
- Audit `/opt/gitops/gitlab/meadow/.gitlab-ci.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
