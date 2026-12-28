```bash
grep -n 'LEGACY_DRIFT_CI117' /opt/gitops/jenkins/orbit/Jenkinsfile
sed -i 's|LEGACY_DRIFT_CI117|Build-orbit|g' /opt/gitops/jenkins/orbit/Jenkinsfile
cat /opt/gitops/jenkins/orbit/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/orbit/Jenkinsfile` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI117`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
