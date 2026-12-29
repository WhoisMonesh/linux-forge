```bash
grep -n 'deprecated_ci_target' /opt/gitops/jenkins/forge/Jenkinsfile
sed -i 's|deprecated_ci_target|Build-forge|g' /opt/gitops/jenkins/forge/Jenkinsfile
cat /opt/gitops/jenkins/forge/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/forge/Jenkinsfile` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
