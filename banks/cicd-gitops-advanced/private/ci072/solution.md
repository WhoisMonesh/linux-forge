```bash
grep -n 'LEGACY_DRIFT_CI072' /opt/gitops/jenkins/bridge/Jenkinsfile
sed -i 's|LEGACY_DRIFT_CI072|Build-bridge|g' /opt/gitops/jenkins/bridge/Jenkinsfile
cat /opt/gitops/jenkins/bridge/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/bridge/Jenkinsfile` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI072`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
