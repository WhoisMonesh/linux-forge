```bash
grep -n 'LEGACY_DRIFT_CI081' /opt/gitops/jenkins/drift/Jenkinsfile
sed -i 's|LEGACY_DRIFT_CI081|Build-drift|g' /opt/gitops/jenkins/drift/Jenkinsfile
cat /opt/gitops/jenkins/drift/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/drift/Jenkinsfile` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI081`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
