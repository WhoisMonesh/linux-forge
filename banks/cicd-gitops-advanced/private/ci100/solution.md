```bash
grep -n 'LEGACY_DRIFT_CI100' /opt/gitops/jenkins/kite/Jenkinsfile
sed -i 's|LEGACY_DRIFT_CI100|Build-kite|g' /opt/gitops/jenkins/kite/Jenkinsfile
cat /opt/gitops/jenkins/kite/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/kite/Jenkinsfile` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI100`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
