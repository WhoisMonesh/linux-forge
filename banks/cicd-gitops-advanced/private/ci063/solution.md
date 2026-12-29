```bash
grep -n 'deprecated_ci_target' /opt/gitops/jenkins/gamma/Jenkinsfile
sed -i 's|deprecated_ci_target|Build-gamma|g' /opt/gitops/jenkins/gamma/Jenkinsfile
cat /opt/gitops/jenkins/gamma/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/gamma/Jenkinsfile` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
