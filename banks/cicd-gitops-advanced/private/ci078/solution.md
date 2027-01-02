```bash
grep -n 'legacy_runner_stage' /opt/gitops/jenkins/comet/Jenkinsfile
sed -i 's|legacy_runner_stage|Build-comet|g' /opt/gitops/jenkins/comet/Jenkinsfile
cat /opt/gitops/jenkins/comet/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/comet/Jenkinsfile` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
