# [Compliance Audit Finding] Jenkinsfile Pipeline for cobalt

Internal security & reliability review raised finding **AUD-5498** for **Jenkinsfile Pipeline for cobalt**.

- **Evidence path:** `/opt/gitops/jenkins/cobalt/Jenkinsfile`
- **Control requirement:** Configuration must explicitly enforce **`Build-cobalt`**.

**Acceptance Criteria:**
- Audit `/opt/gitops/jenkins/cobalt/Jenkinsfile`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
