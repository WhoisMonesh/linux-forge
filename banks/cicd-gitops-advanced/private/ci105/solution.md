```bash
grep -n 'LEGACY_DRIFT_CI105' /opt/gitops/jenkins/lunar/Jenkinsfile
sed -i 's|LEGACY_DRIFT_CI105|Build-lunar|g' /opt/gitops/jenkins/lunar/Jenkinsfile
cat /opt/gitops/jenkins/lunar/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/lunar/Jenkinsfile` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI105`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
