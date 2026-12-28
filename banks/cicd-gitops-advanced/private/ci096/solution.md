```bash
grep -n 'LEGACY_DRIFT_CI096' /opt/gitops/jenkins/iron/Jenkinsfile
sed -i 's|LEGACY_DRIFT_CI096|Build-iron|g' /opt/gitops/jenkins/iron/Jenkinsfile
cat /opt/gitops/jenkins/iron/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/iron/Jenkinsfile` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI096`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
