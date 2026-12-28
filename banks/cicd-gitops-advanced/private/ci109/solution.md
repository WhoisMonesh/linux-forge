```bash
grep -n 'LEGACY_DRIFT_CI109' /opt/gitops/jenkins/mesh/Jenkinsfile
sed -i 's|LEGACY_DRIFT_CI109|Build-mesh|g' /opt/gitops/jenkins/mesh/Jenkinsfile
cat /opt/gitops/jenkins/mesh/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/mesh/Jenkinsfile` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI109`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
