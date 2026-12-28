```bash
grep -n 'LEGACY_DRIFT_CI080' /opt/gitops/jenkins/crown/Jenkinsfile
sed -i 's|LEGACY_DRIFT_CI080|Build-crown|g' /opt/gitops/jenkins/crown/Jenkinsfile
cat /opt/gitops/jenkins/crown/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/crown/Jenkinsfile` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI080`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
