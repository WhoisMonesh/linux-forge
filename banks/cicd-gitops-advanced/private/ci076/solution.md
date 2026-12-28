```bash
grep -n 'LEGACY_DRIFT_CI076' /opt/gitops/jenkins/cloud/Jenkinsfile
sed -i 's|LEGACY_DRIFT_CI076|Build-cloud|g' /opt/gitops/jenkins/cloud/Jenkinsfile
cat /opt/gitops/jenkins/cloud/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/cloud/Jenkinsfile` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI076`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
