# [Compliance Audit Finding] GitHub Actions Workflow: helm-release

Internal security & reliability review raised finding **AUD-7333** for **GitHub Actions Workflow: helm-release**.

- **Evidence path:** `/opt/cicd/.github/workflows/helm-release.yml`
- **Control requirement:** Configuration must explicitly enforce **`name: helm-release`**.

**Acceptance Criteria:**
- Audit `/opt/cicd/.github/workflows/helm-release.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
