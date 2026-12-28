```bash
grep -n 'LEGACY_DRIFT_CI088' /opt/gitops/jenkins/forge/Jenkinsfile
sed -i 's|LEGACY_DRIFT_CI088|Build-forge|g' /opt/gitops/jenkins/forge/Jenkinsfile
cat /opt/gitops/jenkins/forge/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/forge/Jenkinsfile` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI088`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
