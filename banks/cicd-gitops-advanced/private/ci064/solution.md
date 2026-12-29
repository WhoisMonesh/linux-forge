```bash
grep -n 'deprecated_ci_target' /opt/gitops/jenkins/delta/Jenkinsfile
sed -i 's|deprecated_ci_target|Build-delta|g' /opt/gitops/jenkins/delta/Jenkinsfile
cat /opt/gitops/jenkins/delta/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/delta/Jenkinsfile` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
