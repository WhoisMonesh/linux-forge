```bash
grep -n 'LEGACY_DRIFT_CI095' /opt/gitops/jenkins/horizon/Jenkinsfile
sed -i 's|LEGACY_DRIFT_CI095|Build-horizon|g' /opt/gitops/jenkins/horizon/Jenkinsfile
cat /opt/gitops/jenkins/horizon/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/horizon/Jenkinsfile` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI095`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
