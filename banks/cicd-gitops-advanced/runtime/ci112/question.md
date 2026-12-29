# [Change Request] Jenkinsfile Pipeline for nimbus

Production change ticket **CR-6048** requires bringing **`Jenkinsfile Pipeline for nimbus`** back into baseline compliance.

- **Target config:** `/opt/gitops/jenkins/nimbus/Jenkinsfile`
- **Required state:** Must enforce **`Build-nimbus`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/gitops/jenkins/nimbus/Jenkinsfile` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
