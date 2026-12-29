```bash
grep -n 'deprecated_ci_target' /opt/gitops/jenkins/lantern/Jenkinsfile
sed -i 's|deprecated_ci_target|Build-lantern|g' /opt/gitops/jenkins/lantern/Jenkinsfile
cat /opt/gitops/jenkins/lantern/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/lantern/Jenkinsfile` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
