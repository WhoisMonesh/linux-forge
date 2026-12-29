```bash
grep -n 'deprecated_ci_target' /opt/gitops/jenkins/legacy/Jenkinsfile
sed -i 's|deprecated_ci_target|Build-legacy|g' /opt/gitops/jenkins/legacy/Jenkinsfile
cat /opt/gitops/jenkins/legacy/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/legacy/Jenkinsfile` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
