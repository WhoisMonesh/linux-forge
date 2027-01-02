```bash
grep -n 'legacy_runner_stage' /opt/gitops/jenkins/mercury/Jenkinsfile
sed -i 's|legacy_runner_stage|Build-mercury|g' /opt/gitops/jenkins/mercury/Jenkinsfile
cat /opt/gitops/jenkins/mercury/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/mercury/Jenkinsfile` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
