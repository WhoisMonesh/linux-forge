```bash
grep -n 'LEGACY_DRIFT_CI099' /opt/gitops/jenkins/kernel/Jenkinsfile
sed -i 's|LEGACY_DRIFT_CI099|Build-kernel|g' /opt/gitops/jenkins/kernel/Jenkinsfile
cat /opt/gitops/jenkins/kernel/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/kernel/Jenkinsfile` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI099`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
