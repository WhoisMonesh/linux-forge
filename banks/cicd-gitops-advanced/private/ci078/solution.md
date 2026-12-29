```bash
grep -n 'deprecated_ci_target' /opt/gitops/jenkins/comet/Jenkinsfile
sed -i 's|deprecated_ci_target|Build-comet|g' /opt/gitops/jenkins/comet/Jenkinsfile
cat /opt/gitops/jenkins/comet/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/comet/Jenkinsfile` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
