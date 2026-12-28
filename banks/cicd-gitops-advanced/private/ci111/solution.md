```bash
grep -n 'LEGACY_DRIFT_CI111' /opt/gitops/jenkins/nexus/Jenkinsfile
sed -i 's|LEGACY_DRIFT_CI111|Build-nexus|g' /opt/gitops/jenkins/nexus/Jenkinsfile
cat /opt/gitops/jenkins/nexus/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/nexus/Jenkinsfile` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI111`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
