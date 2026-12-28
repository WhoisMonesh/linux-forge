```bash
grep -n 'LEGACY_DRIFT_CI068' /opt/gitops/jenkins/omega/Jenkinsfile
sed -i 's|LEGACY_DRIFT_CI068|Build-omega|g' /opt/gitops/jenkins/omega/Jenkinsfile
cat /opt/gitops/jenkins/omega/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/omega/Jenkinsfile` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI068`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
