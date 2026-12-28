```bash
grep -n 'LEGACY_DRIFT_CI115' /opt/gitops/jenkins/oasis/Jenkinsfile
sed -i 's|LEGACY_DRIFT_CI115|Build-oasis|g' /opt/gitops/jenkins/oasis/Jenkinsfile
cat /opt/gitops/jenkins/oasis/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/oasis/Jenkinsfile` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI115`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
