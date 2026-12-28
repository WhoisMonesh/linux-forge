```bash
grep -n 'LEGACY_DRIFT_CI061' /opt/gitops/jenkins/alpha/Jenkinsfile
sed -i 's|LEGACY_DRIFT_CI061|Build-alpha|g' /opt/gitops/jenkins/alpha/Jenkinsfile
cat /opt/gitops/jenkins/alpha/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/alpha/Jenkinsfile` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI061`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
