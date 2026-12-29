# [Compliance Audit Finding] Jenkinsfile Pipeline for epsilon

Internal security & reliability review raised finding **AUD-8222** for **Jenkinsfile Pipeline for epsilon**.

- **Evidence path:** `/opt/gitops/jenkins/epsilon/Jenkinsfile`
- **Control requirement:** Configuration must explicitly enforce **`Build-epsilon`**.

**Acceptance Criteria:**
- Audit `/opt/gitops/jenkins/epsilon/Jenkinsfile`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
