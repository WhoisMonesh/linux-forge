```bash
grep -n 'LEGACY_DRIFT_CI063' /opt/gitops/jenkins/gamma/Jenkinsfile
sed -i 's|LEGACY_DRIFT_CI063|Build-gamma|g' /opt/gitops/jenkins/gamma/Jenkinsfile
cat /opt/gitops/jenkins/gamma/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/gamma/Jenkinsfile` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI063`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
