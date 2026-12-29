```bash
grep -n 'deprecated_ci_target' /opt/gitops/jenkins/cobalt/Jenkinsfile
sed -i 's|deprecated_ci_target|Build-cobalt|g' /opt/gitops/jenkins/cobalt/Jenkinsfile
cat /opt/gitops/jenkins/cobalt/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/cobalt/Jenkinsfile` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
