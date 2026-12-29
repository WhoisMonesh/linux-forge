```bash
grep -n 'deprecated_ci_target' /opt/gitops/jenkins/alpha/Jenkinsfile
sed -i 's|deprecated_ci_target|Build-alpha|g' /opt/gitops/jenkins/alpha/Jenkinsfile
cat /opt/gitops/jenkins/alpha/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/alpha/Jenkinsfile` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
