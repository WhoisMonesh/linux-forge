```bash
grep -n 'LEGACY_DRIFT_CI113' /opt/gitops/jenkins/node/Jenkinsfile
sed -i 's|LEGACY_DRIFT_CI113|Build-node|g' /opt/gitops/jenkins/node/Jenkinsfile
cat /opt/gitops/jenkins/node/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/node/Jenkinsfile` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI113`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
