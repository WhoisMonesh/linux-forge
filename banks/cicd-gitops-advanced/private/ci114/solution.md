```bash
grep -n 'deprecated_ci_target' /opt/gitops/jenkins/nova/Jenkinsfile
sed -i 's|deprecated_ci_target|Build-nova|g' /opt/gitops/jenkins/nova/Jenkinsfile
cat /opt/gitops/jenkins/nova/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/nova/Jenkinsfile` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
