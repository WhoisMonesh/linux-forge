```bash
grep -n 'LEGACY_DRIFT_CI066' /opt/gitops/jenkins/zeta/Jenkinsfile
sed -i 's|LEGACY_DRIFT_CI066|Build-zeta|g' /opt/gitops/jenkins/zeta/Jenkinsfile
cat /opt/gitops/jenkins/zeta/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/zeta/Jenkinsfile` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI066`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
