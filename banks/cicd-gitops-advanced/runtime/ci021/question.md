# [Compliance Audit Finding] GitLab CI Pipeline for drift

Internal security & reliability review raised finding **AUD-2393** for **GitLab CI Pipeline for drift**.

- **Evidence path:** `/opt/gitops/gitlab/drift/.gitlab-ci.yml`
- **Control requirement:** Configuration must explicitly enforce **`test_drift:`**.

**Acceptance Criteria:**
- Audit `/opt/gitops/gitlab/drift/.gitlab-ci.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
