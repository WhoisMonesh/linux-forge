```bash
grep -n 'deprecated_ci_target' /opt/gitops/jenkins/atlas/Jenkinsfile
sed -i 's|deprecated_ci_target|Build-atlas|g' /opt/gitops/jenkins/atlas/Jenkinsfile
cat /opt/gitops/jenkins/atlas/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/atlas/Jenkinsfile` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
