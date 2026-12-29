```bash
grep -n 'deprecated_ci_target' /opt/gitops/jenkins/jet/Jenkinsfile
sed -i 's|deprecated_ci_target|Build-jet|g' /opt/gitops/jenkins/jet/Jenkinsfile
cat /opt/gitops/jenkins/jet/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/jet/Jenkinsfile` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
