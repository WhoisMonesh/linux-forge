```bash
grep -n 'deprecated_ci_target' /opt/gitops/jenkins/horizon/Jenkinsfile
sed -i 's|deprecated_ci_target|Build-horizon|g' /opt/gitops/jenkins/horizon/Jenkinsfile
cat /opt/gitops/jenkins/horizon/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/horizon/Jenkinsfile` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
