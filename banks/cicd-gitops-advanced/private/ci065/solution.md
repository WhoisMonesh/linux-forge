```bash
grep -n 'deprecated_ci_target' /opt/gitops/jenkins/epsilon/Jenkinsfile
sed -i 's|deprecated_ci_target|Build-epsilon|g' /opt/gitops/jenkins/epsilon/Jenkinsfile
cat /opt/gitops/jenkins/epsilon/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/epsilon/Jenkinsfile` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
