```bash
grep -n 'LEGACY_DRIFT_CI114' /opt/gitops/jenkins/nova/Jenkinsfile
sed -i 's|LEGACY_DRIFT_CI114|Build-nova|g' /opt/gitops/jenkins/nova/Jenkinsfile
cat /opt/gitops/jenkins/nova/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/nova/Jenkinsfile` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI114`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
