```bash
grep -n 'LEGACY_DRIFT_CI074' /opt/gitops/jenkins/cedar/Jenkinsfile
sed -i 's|LEGACY_DRIFT_CI074|Build-cedar|g' /opt/gitops/jenkins/cedar/Jenkinsfile
cat /opt/gitops/jenkins/cedar/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/cedar/Jenkinsfile` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI074`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
