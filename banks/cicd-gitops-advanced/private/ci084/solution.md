```bash
grep -n 'deprecated_ci_target' /opt/gitops/jenkins/ember/Jenkinsfile
sed -i 's|deprecated_ci_target|Build-ember|g' /opt/gitops/jenkins/ember/Jenkinsfile
cat /opt/gitops/jenkins/ember/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/ember/Jenkinsfile` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
