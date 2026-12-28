```bash
grep -n 'LEGACY_DRIFT_CI084' /opt/gitops/jenkins/ember/Jenkinsfile
sed -i 's|LEGACY_DRIFT_CI084|Build-ember|g' /opt/gitops/jenkins/ember/Jenkinsfile
cat /opt/gitops/jenkins/ember/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/ember/Jenkinsfile` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI084`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
