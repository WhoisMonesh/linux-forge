```bash
grep -n 'deprecated_ci_target' /opt/gitops/jenkins/beta/Jenkinsfile
sed -i 's|deprecated_ci_target|Build-beta|g' /opt/gitops/jenkins/beta/Jenkinsfile
cat /opt/gitops/jenkins/beta/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/beta/Jenkinsfile` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
