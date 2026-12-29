```bash
grep -n 'deprecated_ci_target' /opt/gitops/jenkins/nexus/Jenkinsfile
sed -i 's|deprecated_ci_target|Build-nexus|g' /opt/gitops/jenkins/nexus/Jenkinsfile
cat /opt/gitops/jenkins/nexus/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/nexus/Jenkinsfile` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
