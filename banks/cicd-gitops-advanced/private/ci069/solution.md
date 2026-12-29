```bash
grep -n 'deprecated_ci_target' /opt/gitops/jenkins/apex/Jenkinsfile
sed -i 's|deprecated_ci_target|Build-apex|g' /opt/gitops/jenkins/apex/Jenkinsfile
cat /opt/gitops/jenkins/apex/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/apex/Jenkinsfile` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
