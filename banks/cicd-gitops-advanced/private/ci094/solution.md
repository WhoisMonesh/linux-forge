```bash
grep -n 'deprecated_ci_target' /opt/gitops/jenkins/helix/Jenkinsfile
sed -i 's|deprecated_ci_target|Build-helix|g' /opt/gitops/jenkins/helix/Jenkinsfile
cat /opt/gitops/jenkins/helix/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/helix/Jenkinsfile` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
