```bash
grep -n 'deprecated_ci_target' /opt/gitops/jenkins/kernel/Jenkinsfile
sed -i 's|deprecated_ci_target|Build-kernel|g' /opt/gitops/jenkins/kernel/Jenkinsfile
cat /opt/gitops/jenkins/kernel/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/kernel/Jenkinsfile` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
