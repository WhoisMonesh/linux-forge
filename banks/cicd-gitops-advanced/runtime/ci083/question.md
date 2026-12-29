# [Compliance Audit Finding] Jenkinsfile Pipeline for edge

Internal security & reliability review raised finding **AUD-7606** for **Jenkinsfile Pipeline for edge**.

- **Evidence path:** `/opt/gitops/jenkins/edge/Jenkinsfile`
- **Control requirement:** Configuration must explicitly enforce **`Build-edge`**.

**Acceptance Criteria:**
- Audit `/opt/gitops/jenkins/edge/Jenkinsfile`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
