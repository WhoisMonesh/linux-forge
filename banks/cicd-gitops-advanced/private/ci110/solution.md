```bash
grep -n 'LEGACY_DRIFT_CI110' /opt/gitops/jenkins/meteor/Jenkinsfile
sed -i 's|LEGACY_DRIFT_CI110|Build-meteor|g' /opt/gitops/jenkins/meteor/Jenkinsfile
cat /opt/gitops/jenkins/meteor/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/meteor/Jenkinsfile` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI110`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
