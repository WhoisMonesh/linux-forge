```bash
grep -n 'LEGACY_DRIFT_CI077' /opt/gitops/jenkins/cobalt/Jenkinsfile
sed -i 's|LEGACY_DRIFT_CI077|Build-cobalt|g' /opt/gitops/jenkins/cobalt/Jenkinsfile
cat /opt/gitops/jenkins/cobalt/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/cobalt/Jenkinsfile` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI077`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
