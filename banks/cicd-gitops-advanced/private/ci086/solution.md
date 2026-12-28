```bash
grep -n 'LEGACY_DRIFT_CI086' /opt/gitops/jenkins/fiber/Jenkinsfile
sed -i 's|LEGACY_DRIFT_CI086|Build-fiber|g' /opt/gitops/jenkins/fiber/Jenkinsfile
cat /opt/gitops/jenkins/fiber/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/fiber/Jenkinsfile` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI086`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
