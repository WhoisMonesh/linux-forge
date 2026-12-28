```bash
grep -n 'LEGACY_DRIFT_CI101' /opt/gitops/jenkins/lantern/Jenkinsfile
sed -i 's|LEGACY_DRIFT_CI101|Build-lantern|g' /opt/gitops/jenkins/lantern/Jenkinsfile
cat /opt/gitops/jenkins/lantern/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/lantern/Jenkinsfile` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI101`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
