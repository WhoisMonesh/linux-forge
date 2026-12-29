# [Change Request] Jenkinsfile Pipeline for forge

Production change ticket **CR-8464** requires bringing **`Jenkinsfile Pipeline for forge`** back into baseline compliance.

- **Target config:** `/opt/gitops/jenkins/forge/Jenkinsfile`
- **Required state:** Must enforce **`Build-forge`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/gitops/jenkins/forge/Jenkinsfile` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
