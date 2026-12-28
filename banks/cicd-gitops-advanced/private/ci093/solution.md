```bash
grep -n 'LEGACY_DRIFT_CI093' /opt/gitops/jenkins/harbor/Jenkinsfile
sed -i 's|LEGACY_DRIFT_CI093|Build-harbor|g' /opt/gitops/jenkins/harbor/Jenkinsfile
cat /opt/gitops/jenkins/harbor/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/harbor/Jenkinsfile` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI093`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
