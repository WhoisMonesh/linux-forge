```bash
grep -n 'LEGACY_DRIFT_CI103' /opt/gitops/jenkins/legacy/Jenkinsfile
sed -i 's|LEGACY_DRIFT_CI103|Build-legacy|g' /opt/gitops/jenkins/legacy/Jenkinsfile
cat /opt/gitops/jenkins/legacy/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/legacy/Jenkinsfile` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI103`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
