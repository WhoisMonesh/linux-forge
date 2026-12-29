```bash
grep -n 'deprecated_ci_target' /opt/gitops/jenkins/origin/Jenkinsfile
sed -i 's|deprecated_ci_target|Build-origin|g' /opt/gitops/jenkins/origin/Jenkinsfile
cat /opt/gitops/jenkins/origin/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/origin/Jenkinsfile` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
