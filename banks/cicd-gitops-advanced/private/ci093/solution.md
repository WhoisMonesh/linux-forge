```bash
grep -n 'deprecated_ci_target' /opt/gitops/jenkins/harbor/Jenkinsfile
sed -i 's|deprecated_ci_target|Build-harbor|g' /opt/gitops/jenkins/harbor/Jenkinsfile
cat /opt/gitops/jenkins/harbor/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/harbor/Jenkinsfile` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
