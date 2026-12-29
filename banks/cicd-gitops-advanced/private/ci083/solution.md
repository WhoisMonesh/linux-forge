```bash
grep -n 'deprecated_ci_target' /opt/gitops/jenkins/edge/Jenkinsfile
sed -i 's|deprecated_ci_target|Build-edge|g' /opt/gitops/jenkins/edge/Jenkinsfile
cat /opt/gitops/jenkins/edge/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/edge/Jenkinsfile` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
