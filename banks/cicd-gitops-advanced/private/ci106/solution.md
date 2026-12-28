```bash
grep -n 'LEGACY_DRIFT_CI106' /opt/gitops/jenkins/matrix/Jenkinsfile
sed -i 's|LEGACY_DRIFT_CI106|Build-matrix|g' /opt/gitops/jenkins/matrix/Jenkinsfile
cat /opt/gitops/jenkins/matrix/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/matrix/Jenkinsfile` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI106`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
