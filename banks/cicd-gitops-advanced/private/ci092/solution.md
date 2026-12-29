```bash
grep -n 'deprecated_ci_target' /opt/gitops/jenkins/granite/Jenkinsfile
sed -i 's|deprecated_ci_target|Build-granite|g' /opt/gitops/jenkins/granite/Jenkinsfile
cat /opt/gitops/jenkins/granite/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/granite/Jenkinsfile` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
