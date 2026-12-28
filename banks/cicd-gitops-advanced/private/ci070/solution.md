```bash
grep -n 'LEGACY_DRIFT_CI070' /opt/gitops/jenkins/atlas/Jenkinsfile
sed -i 's|LEGACY_DRIFT_CI070|Build-atlas|g' /opt/gitops/jenkins/atlas/Jenkinsfile
cat /opt/gitops/jenkins/atlas/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/atlas/Jenkinsfile` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI070`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
