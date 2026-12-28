```bash
grep -n 'LEGACY_DRIFT_CI064' /opt/gitops/jenkins/delta/Jenkinsfile
sed -i 's|LEGACY_DRIFT_CI064|Build-delta|g' /opt/gitops/jenkins/delta/Jenkinsfile
cat /opt/gitops/jenkins/delta/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/delta/Jenkinsfile` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI064`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
