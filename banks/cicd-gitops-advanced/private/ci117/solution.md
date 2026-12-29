```bash
grep -n 'deprecated_ci_target' /opt/gitops/jenkins/orbit/Jenkinsfile
sed -i 's|deprecated_ci_target|Build-orbit|g' /opt/gitops/jenkins/orbit/Jenkinsfile
cat /opt/gitops/jenkins/orbit/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/orbit/Jenkinsfile` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
