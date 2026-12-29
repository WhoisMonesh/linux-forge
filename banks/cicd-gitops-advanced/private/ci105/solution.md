```bash
grep -n 'deprecated_ci_target' /opt/gitops/jenkins/lunar/Jenkinsfile
sed -i 's|deprecated_ci_target|Build-lunar|g' /opt/gitops/jenkins/lunar/Jenkinsfile
cat /opt/gitops/jenkins/lunar/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/lunar/Jenkinsfile` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
