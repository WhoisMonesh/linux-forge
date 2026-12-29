```bash
grep -n 'deprecated_ci_target' /opt/gitops/jenkins/cloud/Jenkinsfile
sed -i 's|deprecated_ci_target|Build-cloud|g' /opt/gitops/jenkins/cloud/Jenkinsfile
cat /opt/gitops/jenkins/cloud/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/cloud/Jenkinsfile` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
