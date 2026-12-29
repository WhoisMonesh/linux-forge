# [Compliance Audit Finding] GitLab CI Pipeline for ember

Internal security & reliability review raised finding **AUD-2426** for **GitLab CI Pipeline for ember**.

- **Evidence path:** `/opt/gitops/gitlab/ember/.gitlab-ci.yml`
- **Control requirement:** Configuration must explicitly enforce **`test_ember:`**.

**Acceptance Criteria:**
- Audit `/opt/gitops/gitlab/ember/.gitlab-ci.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
