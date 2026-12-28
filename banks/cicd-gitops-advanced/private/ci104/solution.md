```bash
grep -n 'LEGACY_DRIFT_CI104' /opt/gitops/jenkins/lens/Jenkinsfile
sed -i 's|LEGACY_DRIFT_CI104|Build-lens|g' /opt/gitops/jenkins/lens/Jenkinsfile
cat /opt/gitops/jenkins/lens/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/lens/Jenkinsfile` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI104`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
