```bash
grep -n 'deprecated_ci_target' /opt/gitops/jenkins/bridge/Jenkinsfile
sed -i 's|deprecated_ci_target|Build-bridge|g' /opt/gitops/jenkins/bridge/Jenkinsfile
cat /opt/gitops/jenkins/bridge/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/bridge/Jenkinsfile` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
