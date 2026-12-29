```bash
grep -n 'deprecated_ci_target' /opt/gitops/jenkins/frost/Jenkinsfile
sed -i 's|deprecated_ci_target|Build-frost|g' /opt/gitops/jenkins/frost/Jenkinsfile
cat /opt/gitops/jenkins/frost/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/frost/Jenkinsfile` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
