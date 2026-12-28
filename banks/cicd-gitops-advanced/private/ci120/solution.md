```bash
grep -n 'LEGACY_DRIFT_CI120' /opt/gitops/jenkins/peak/Jenkinsfile
sed -i 's|LEGACY_DRIFT_CI120|Build-peak|g' /opt/gitops/jenkins/peak/Jenkinsfile
cat /opt/gitops/jenkins/peak/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/peak/Jenkinsfile` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI120`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
