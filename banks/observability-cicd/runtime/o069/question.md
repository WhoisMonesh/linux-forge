# [Compliance Audit Finding] GitHub Actions Workflow: dr-drill

Internal security & reliability review raised finding **AUD-7149** for **GitHub Actions Workflow: dr-drill**.

- **Evidence path:** `/opt/cicd/.github/workflows/dr-drill.yml`
- **Control requirement:** Configuration must explicitly enforce **`name: dr-drill`**.

**Acceptance Criteria:**
- Audit `/opt/cicd/.github/workflows/dr-drill.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
