```bash
grep -n 'deprecated_ci_target' /opt/gitops/jenkins/falcon/Jenkinsfile
sed -i 's|deprecated_ci_target|Build-falcon|g' /opt/gitops/jenkins/falcon/Jenkinsfile
cat /opt/gitops/jenkins/falcon/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/falcon/Jenkinsfile` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
