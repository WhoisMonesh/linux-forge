# [Compliance Audit Finding] Jenkinsfile Pipeline for cloud

Internal security & reliability review raised finding **AUD-3489** for **Jenkinsfile Pipeline for cloud**.

- **Evidence path:** `/opt/gitops/jenkins/cloud/Jenkinsfile`
- **Control requirement:** Configuration must explicitly enforce **`Build-cloud`**.

**Acceptance Criteria:**
- Audit `/opt/gitops/jenkins/cloud/Jenkinsfile`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
