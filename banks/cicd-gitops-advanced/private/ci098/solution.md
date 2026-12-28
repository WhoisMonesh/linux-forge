```bash
grep -n 'LEGACY_DRIFT_CI098' /opt/gitops/jenkins/jet/Jenkinsfile
sed -i 's|LEGACY_DRIFT_CI098|Build-jet|g' /opt/gitops/jenkins/jet/Jenkinsfile
cat /opt/gitops/jenkins/jet/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/jet/Jenkinsfile` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI098`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
