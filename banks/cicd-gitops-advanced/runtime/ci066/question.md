# [Change Request] Jenkinsfile Pipeline for zeta

Production change ticket **CR-5378** requires bringing **`Jenkinsfile Pipeline for zeta`** back into baseline compliance.

- **Target config:** `/opt/gitops/jenkins/zeta/Jenkinsfile`
- **Required state:** Must enforce **`Build-zeta`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/gitops/jenkins/zeta/Jenkinsfile` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
