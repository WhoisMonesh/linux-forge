```bash
grep -n 'deprecated_ci_target' /opt/gitops/jenkins/peak/Jenkinsfile
sed -i 's|deprecated_ci_target|Build-peak|g' /opt/gitops/jenkins/peak/Jenkinsfile
cat /opt/gitops/jenkins/peak/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/peak/Jenkinsfile` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
