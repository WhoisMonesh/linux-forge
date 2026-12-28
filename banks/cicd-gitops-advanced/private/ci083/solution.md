```bash
grep -n 'LEGACY_DRIFT_CI083' /opt/gitops/jenkins/edge/Jenkinsfile
sed -i 's|LEGACY_DRIFT_CI083|Build-edge|g' /opt/gitops/jenkins/edge/Jenkinsfile
cat /opt/gitops/jenkins/edge/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/edge/Jenkinsfile` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI083`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
