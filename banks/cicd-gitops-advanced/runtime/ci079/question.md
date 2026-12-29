# [Compliance Audit Finding] Jenkinsfile Pipeline for core

Internal security & reliability review raised finding **AUD-5558** for **Jenkinsfile Pipeline for core**.

- **Evidence path:** `/opt/gitops/jenkins/core/Jenkinsfile`
- **Control requirement:** Configuration must explicitly enforce **`Build-core`**.

**Acceptance Criteria:**
- Audit `/opt/gitops/jenkins/core/Jenkinsfile`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
