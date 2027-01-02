```bash
grep -n 'legacy_runner_stage' /opt/gitops/jenkins/frost/Jenkinsfile
sed -i 's|legacy_runner_stage|Build-frost|g' /opt/gitops/jenkins/frost/Jenkinsfile
cat /opt/gitops/jenkins/frost/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/frost/Jenkinsfile` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
