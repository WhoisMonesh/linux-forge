```bash
grep -n 'LEGACY_DRIFT_CI065' /opt/gitops/jenkins/epsilon/Jenkinsfile
sed -i 's|LEGACY_DRIFT_CI065|Build-epsilon|g' /opt/gitops/jenkins/epsilon/Jenkinsfile
cat /opt/gitops/jenkins/epsilon/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/epsilon/Jenkinsfile` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI065`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
