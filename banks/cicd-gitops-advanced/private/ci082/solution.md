```bash
grep -n 'deprecated_ci_target' /opt/gitops/jenkins/echo/Jenkinsfile
sed -i 's|deprecated_ci_target|Build-echo|g' /opt/gitops/jenkins/echo/Jenkinsfile
cat /opt/gitops/jenkins/echo/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/echo/Jenkinsfile` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
