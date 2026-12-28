```bash
grep -n 'LEGACY_DRIFT_CI082' /opt/gitops/jenkins/echo/Jenkinsfile
sed -i 's|LEGACY_DRIFT_CI082|Build-echo|g' /opt/gitops/jenkins/echo/Jenkinsfile
cat /opt/gitops/jenkins/echo/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/echo/Jenkinsfile` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI082`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
