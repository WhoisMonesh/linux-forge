# [Change Request] Jenkinsfile Pipeline for onyx

Production change ticket **CR-9429** requires bringing **`Jenkinsfile Pipeline for onyx`** back into baseline compliance.

- **Target config:** `/opt/gitops/jenkins/onyx/Jenkinsfile`
- **Required state:** Must enforce **`Build-onyx`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/gitops/jenkins/onyx/Jenkinsfile` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
