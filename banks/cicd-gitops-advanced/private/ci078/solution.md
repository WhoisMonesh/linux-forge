```bash
grep -n 'LEGACY_DRIFT_CI078' /opt/gitops/jenkins/comet/Jenkinsfile
sed -i 's|LEGACY_DRIFT_CI078|Build-comet|g' /opt/gitops/jenkins/comet/Jenkinsfile
cat /opt/gitops/jenkins/comet/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/comet/Jenkinsfile` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI078`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
