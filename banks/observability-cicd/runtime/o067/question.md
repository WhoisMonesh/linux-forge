# [Compliance Audit Finding] GitHub Actions Workflow: changelog-gen

Internal security & reliability review raised finding **AUD-3009** for **GitHub Actions Workflow: changelog-gen**.

- **Evidence path:** `/opt/cicd/.github/workflows/changelog-gen.yml`
- **Control requirement:** Configuration must explicitly enforce **`name: changelog-gen`**.

**Acceptance Criteria:**
- Audit `/opt/cicd/.github/workflows/changelog-gen.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
