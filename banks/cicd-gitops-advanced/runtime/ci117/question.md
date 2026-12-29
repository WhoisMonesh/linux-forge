# [Change Request] Jenkinsfile Pipeline for orbit

Production change ticket **CR-5017** requires bringing **`Jenkinsfile Pipeline for orbit`** back into baseline compliance.

- **Target config:** `/opt/gitops/jenkins/orbit/Jenkinsfile`
- **Required state:** Must enforce **`Build-orbit`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/gitops/jenkins/orbit/Jenkinsfile` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
