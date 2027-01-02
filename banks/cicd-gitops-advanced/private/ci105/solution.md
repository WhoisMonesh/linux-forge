```bash
grep -n 'legacy_runner_stage' /opt/gitops/jenkins/lunar/Jenkinsfile
sed -i 's|legacy_runner_stage|Build-lunar|g' /opt/gitops/jenkins/lunar/Jenkinsfile
cat /opt/gitops/jenkins/lunar/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/lunar/Jenkinsfile` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
