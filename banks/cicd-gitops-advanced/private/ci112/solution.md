```bash
grep -n 'LEGACY_DRIFT_CI112' /opt/gitops/jenkins/nimbus/Jenkinsfile
sed -i 's|LEGACY_DRIFT_CI112|Build-nimbus|g' /opt/gitops/jenkins/nimbus/Jenkinsfile
cat /opt/gitops/jenkins/nimbus/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/nimbus/Jenkinsfile` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI112`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
