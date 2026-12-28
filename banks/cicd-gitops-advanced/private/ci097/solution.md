```bash
grep -n 'LEGACY_DRIFT_CI097' /opt/gitops/jenkins/jade/Jenkinsfile
sed -i 's|LEGACY_DRIFT_CI097|Build-jade|g' /opt/gitops/jenkins/jade/Jenkinsfile
cat /opt/gitops/jenkins/jade/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/jade/Jenkinsfile` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI097`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
