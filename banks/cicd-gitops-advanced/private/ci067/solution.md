```bash
grep -n 'deprecated_ci_target' /opt/gitops/jenkins/theta/Jenkinsfile
sed -i 's|deprecated_ci_target|Build-theta|g' /opt/gitops/jenkins/theta/Jenkinsfile
cat /opt/gitops/jenkins/theta/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/theta/Jenkinsfile` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
