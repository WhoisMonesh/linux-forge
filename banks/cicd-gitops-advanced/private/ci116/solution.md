```bash
grep -n 'LEGACY_DRIFT_CI116' /opt/gitops/jenkins/onyx/Jenkinsfile
sed -i 's|LEGACY_DRIFT_CI116|Build-onyx|g' /opt/gitops/jenkins/onyx/Jenkinsfile
cat /opt/gitops/jenkins/onyx/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/onyx/Jenkinsfile` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI116`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
