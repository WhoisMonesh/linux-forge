```bash
grep -n 'deprecated_ci_target' /opt/gitops/jenkins/node/Jenkinsfile
sed -i 's|deprecated_ci_target|Build-node|g' /opt/gitops/jenkins/node/Jenkinsfile
cat /opt/gitops/jenkins/node/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/node/Jenkinsfile` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
