```bash
grep -n 'deprecated_ci_target' /opt/gitops/jenkins/iron/Jenkinsfile
sed -i 's|deprecated_ci_target|Build-iron|g' /opt/gitops/jenkins/iron/Jenkinsfile
cat /opt/gitops/jenkins/iron/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/iron/Jenkinsfile` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
