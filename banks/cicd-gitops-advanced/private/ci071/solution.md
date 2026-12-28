```bash
grep -n 'LEGACY_DRIFT_CI071' /opt/gitops/jenkins/beacon/Jenkinsfile
sed -i 's|LEGACY_DRIFT_CI071|Build-beacon|g' /opt/gitops/jenkins/beacon/Jenkinsfile
cat /opt/gitops/jenkins/beacon/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/beacon/Jenkinsfile` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI071`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
