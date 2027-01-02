```bash
grep -n 'legacy_runner_stage' /opt/gitops/jenkins/meadow/Jenkinsfile
sed -i 's|legacy_runner_stage|Build-meadow|g' /opt/gitops/jenkins/meadow/Jenkinsfile
cat /opt/gitops/jenkins/meadow/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/meadow/Jenkinsfile` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
