```bash
grep -n 'deprecated_ci_target' /opt/gitops/jenkins/lens/Jenkinsfile
sed -i 's|deprecated_ci_target|Build-lens|g' /opt/gitops/jenkins/lens/Jenkinsfile
cat /opt/gitops/jenkins/lens/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/lens/Jenkinsfile` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
