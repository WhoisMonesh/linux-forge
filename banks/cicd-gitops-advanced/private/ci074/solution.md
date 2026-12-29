```bash
grep -n 'deprecated_ci_target' /opt/gitops/jenkins/cedar/Jenkinsfile
sed -i 's|deprecated_ci_target|Build-cedar|g' /opt/gitops/jenkins/cedar/Jenkinsfile
cat /opt/gitops/jenkins/cedar/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/cedar/Jenkinsfile` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
