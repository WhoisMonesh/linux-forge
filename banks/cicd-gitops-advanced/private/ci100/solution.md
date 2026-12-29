```bash
grep -n 'deprecated_ci_target' /opt/gitops/jenkins/kite/Jenkinsfile
sed -i 's|deprecated_ci_target|Build-kite|g' /opt/gitops/jenkins/kite/Jenkinsfile
cat /opt/gitops/jenkins/kite/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/kite/Jenkinsfile` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
