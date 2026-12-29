# [Compliance Audit Finding] GitHub Actions Workflow: java-maven-ci

Internal security & reliability review raised finding **AUD-1242** for **GitHub Actions Workflow: java-maven-ci**.

- **Evidence path:** `/opt/cicd/.github/workflows/java-maven-ci.yml`
- **Control requirement:** Configuration must explicitly enforce **`name: java-maven-ci`**.

**Acceptance Criteria:**
- Audit `/opt/cicd/.github/workflows/java-maven-ci.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
