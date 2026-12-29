```bash
grep -n 'deprecated_ci_target' /opt/gitops/jenkins/fusion/Jenkinsfile
sed -i 's|deprecated_ci_target|Build-fusion|g' /opt/gitops/jenkins/fusion/Jenkinsfile
cat /opt/gitops/jenkins/fusion/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/fusion/Jenkinsfile` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
