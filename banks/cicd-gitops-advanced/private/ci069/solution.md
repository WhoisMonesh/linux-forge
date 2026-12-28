```bash
grep -n 'LEGACY_DRIFT_CI069' /opt/gitops/jenkins/apex/Jenkinsfile
sed -i 's|LEGACY_DRIFT_CI069|Build-apex|g' /opt/gitops/jenkins/apex/Jenkinsfile
cat /opt/gitops/jenkins/apex/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/apex/Jenkinsfile` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI069`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
