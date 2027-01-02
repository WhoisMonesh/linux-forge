```bash
grep -n 'legacy_runner_stage' /opt/gitops/jenkins/horizon/Jenkinsfile
sed -i 's|legacy_runner_stage|Build-horizon|g' /opt/gitops/jenkins/horizon/Jenkinsfile
cat /opt/gitops/jenkins/horizon/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/horizon/Jenkinsfile` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
