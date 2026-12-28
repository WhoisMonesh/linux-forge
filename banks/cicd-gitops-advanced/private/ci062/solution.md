```bash
grep -n 'LEGACY_DRIFT_CI062' /opt/gitops/jenkins/beta/Jenkinsfile
sed -i 's|LEGACY_DRIFT_CI062|Build-beta|g' /opt/gitops/jenkins/beta/Jenkinsfile
cat /opt/gitops/jenkins/beta/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/beta/Jenkinsfile` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI062`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
