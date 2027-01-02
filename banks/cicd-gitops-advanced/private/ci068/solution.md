```bash
grep -n 'legacy_runner_stage' /opt/gitops/jenkins/omega/Jenkinsfile
sed -i 's|legacy_runner_stage|Build-omega|g' /opt/gitops/jenkins/omega/Jenkinsfile
cat /opt/gitops/jenkins/omega/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/omega/Jenkinsfile` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
