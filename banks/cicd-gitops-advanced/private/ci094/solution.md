```bash
grep -n 'LEGACY_DRIFT_CI094' /opt/gitops/jenkins/helix/Jenkinsfile
sed -i 's|LEGACY_DRIFT_CI094|Build-helix|g' /opt/gitops/jenkins/helix/Jenkinsfile
cat /opt/gitops/jenkins/helix/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/helix/Jenkinsfile` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI094`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
