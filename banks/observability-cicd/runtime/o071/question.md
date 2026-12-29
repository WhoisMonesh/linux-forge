# [Compliance Audit Finding] GitHub Actions Workflow: docs-publish

Internal security & reliability review raised finding **AUD-9312** for **GitHub Actions Workflow: docs-publish**.

- **Evidence path:** `/opt/cicd/.github/workflows/docs-publish.yml`
- **Control requirement:** Configuration must explicitly enforce **`name: docs-publish`**.

**Acceptance Criteria:**
- Audit `/opt/cicd/.github/workflows/docs-publish.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
