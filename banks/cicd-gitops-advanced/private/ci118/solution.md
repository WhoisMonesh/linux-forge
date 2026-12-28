```bash
grep -n 'LEGACY_DRIFT_CI118' /opt/gitops/jenkins/origin/Jenkinsfile
sed -i 's|LEGACY_DRIFT_CI118|Build-origin|g' /opt/gitops/jenkins/origin/Jenkinsfile
cat /opt/gitops/jenkins/origin/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/origin/Jenkinsfile` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI118`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
