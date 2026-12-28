```bash
grep -n 'LEGACY_DRIFT_CI108' /opt/gitops/jenkins/mercury/Jenkinsfile
sed -i 's|LEGACY_DRIFT_CI108|Build-mercury|g' /opt/gitops/jenkins/mercury/Jenkinsfile
cat /opt/gitops/jenkins/mercury/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/mercury/Jenkinsfile` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI108`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
