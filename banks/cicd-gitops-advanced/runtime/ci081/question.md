# [Compliance Audit Finding] Jenkinsfile Pipeline for drift

Internal security & reliability review raised finding **AUD-3262** for **Jenkinsfile Pipeline for drift**.

- **Evidence path:** `/opt/gitops/jenkins/drift/Jenkinsfile`
- **Control requirement:** Configuration must explicitly enforce **`Build-drift`**.

**Acceptance Criteria:**
- Audit `/opt/gitops/jenkins/drift/Jenkinsfile`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
