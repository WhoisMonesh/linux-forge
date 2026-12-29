```bash
grep -n 'deprecated_ci_target' /opt/gitops/jenkins/matrix/Jenkinsfile
sed -i 's|deprecated_ci_target|Build-matrix|g' /opt/gitops/jenkins/matrix/Jenkinsfile
cat /opt/gitops/jenkins/matrix/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/matrix/Jenkinsfile` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
