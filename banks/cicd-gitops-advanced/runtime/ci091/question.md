# [Compliance Audit Finding] Jenkinsfile Pipeline for glide

Internal security & reliability review raised finding **AUD-2181** for **Jenkinsfile Pipeline for glide**.

- **Evidence path:** `/opt/gitops/jenkins/glide/Jenkinsfile`
- **Control requirement:** Configuration must explicitly enforce **`Build-glide`**.

**Acceptance Criteria:**
- Audit `/opt/gitops/jenkins/glide/Jenkinsfile`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
