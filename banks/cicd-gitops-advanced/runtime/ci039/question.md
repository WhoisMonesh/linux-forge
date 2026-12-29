# [Compliance Audit Finding] GitLab CI Pipeline for kernel

Internal security & reliability review raised finding **AUD-7616** for **GitLab CI Pipeline for kernel**.

- **Evidence path:** `/opt/gitops/gitlab/kernel/.gitlab-ci.yml`
- **Control requirement:** Configuration must explicitly enforce **`test_kernel:`**.

**Acceptance Criteria:**
- Audit `/opt/gitops/gitlab/kernel/.gitlab-ci.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
