```bash
grep -n 'LEGACY_DRIFT_CI067' /opt/gitops/jenkins/theta/Jenkinsfile
sed -i 's|LEGACY_DRIFT_CI067|Build-theta|g' /opt/gitops/jenkins/theta/Jenkinsfile
cat /opt/gitops/jenkins/theta/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/theta/Jenkinsfile` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI067`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
