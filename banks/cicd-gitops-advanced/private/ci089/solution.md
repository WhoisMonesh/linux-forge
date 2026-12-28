```bash
grep -n 'LEGACY_DRIFT_CI089' /opt/gitops/jenkins/frost/Jenkinsfile
sed -i 's|LEGACY_DRIFT_CI089|Build-frost|g' /opt/gitops/jenkins/frost/Jenkinsfile
cat /opt/gitops/jenkins/frost/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/frost/Jenkinsfile` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI089`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
