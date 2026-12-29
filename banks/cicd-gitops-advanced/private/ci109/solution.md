```bash
grep -n 'deprecated_ci_target' /opt/gitops/jenkins/mesh/Jenkinsfile
sed -i 's|deprecated_ci_target|Build-mesh|g' /opt/gitops/jenkins/mesh/Jenkinsfile
cat /opt/gitops/jenkins/mesh/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/mesh/Jenkinsfile` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
