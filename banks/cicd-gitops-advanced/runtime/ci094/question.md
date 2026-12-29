# [Compliance Audit Finding] Jenkinsfile Pipeline for helix

Internal security & reliability review raised finding **AUD-9266** for **Jenkinsfile Pipeline for helix**.

- **Evidence path:** `/opt/gitops/jenkins/helix/Jenkinsfile`
- **Control requirement:** Configuration must explicitly enforce **`Build-helix`**.

**Acceptance Criteria:**
- Audit `/opt/gitops/jenkins/helix/Jenkinsfile`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
