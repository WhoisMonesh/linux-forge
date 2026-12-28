```bash
grep -n 'LEGACY_DRIFT_CI085' /opt/gitops/jenkins/falcon/Jenkinsfile
sed -i 's|LEGACY_DRIFT_CI085|Build-falcon|g' /opt/gitops/jenkins/falcon/Jenkinsfile
cat /opt/gitops/jenkins/falcon/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/falcon/Jenkinsfile` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI085`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
