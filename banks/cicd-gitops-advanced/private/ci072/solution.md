```bash
grep -n 'legacy_runner_stage' /opt/gitops/jenkins/bridge/Jenkinsfile
sed -i 's|legacy_runner_stage|Build-bridge|g' /opt/gitops/jenkins/bridge/Jenkinsfile
cat /opt/gitops/jenkins/bridge/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/bridge/Jenkinsfile` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
