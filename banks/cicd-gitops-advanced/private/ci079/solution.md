```bash
grep -n 'LEGACY_DRIFT_CI079' /opt/gitops/jenkins/core/Jenkinsfile
sed -i 's|LEGACY_DRIFT_CI079|Build-core|g' /opt/gitops/jenkins/core/Jenkinsfile
cat /opt/gitops/jenkins/core/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/core/Jenkinsfile` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI079`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
