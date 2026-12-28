```bash
grep -n 'LEGACY_DRIFT_CI092' /opt/gitops/jenkins/granite/Jenkinsfile
sed -i 's|LEGACY_DRIFT_CI092|Build-granite|g' /opt/gitops/jenkins/granite/Jenkinsfile
cat /opt/gitops/jenkins/granite/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/granite/Jenkinsfile` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI092`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
