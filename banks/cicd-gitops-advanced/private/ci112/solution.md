```bash
grep -n 'deprecated_ci_target' /opt/gitops/jenkins/nimbus/Jenkinsfile
sed -i 's|deprecated_ci_target|Build-nimbus|g' /opt/gitops/jenkins/nimbus/Jenkinsfile
cat /opt/gitops/jenkins/nimbus/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/nimbus/Jenkinsfile` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
