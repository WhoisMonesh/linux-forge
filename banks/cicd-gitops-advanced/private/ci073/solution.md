```bash
grep -n 'LEGACY_DRIFT_CI073' /opt/gitops/jenkins/carbon/Jenkinsfile
sed -i 's|LEGACY_DRIFT_CI073|Build-carbon|g' /opt/gitops/jenkins/carbon/Jenkinsfile
cat /opt/gitops/jenkins/carbon/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/carbon/Jenkinsfile` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI073`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
