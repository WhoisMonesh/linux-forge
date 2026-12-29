```bash
grep -n 'deprecated_ci_target' /opt/gitops/jenkins/mercury/Jenkinsfile
sed -i 's|deprecated_ci_target|Build-mercury|g' /opt/gitops/jenkins/mercury/Jenkinsfile
cat /opt/gitops/jenkins/mercury/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/mercury/Jenkinsfile` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
