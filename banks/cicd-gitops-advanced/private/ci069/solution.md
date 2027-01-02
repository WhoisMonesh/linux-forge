```bash
grep -n 'legacy_runner_stage' /opt/gitops/jenkins/apex/Jenkinsfile
sed -i 's|legacy_runner_stage|Build-apex|g' /opt/gitops/jenkins/apex/Jenkinsfile
cat /opt/gitops/jenkins/apex/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/apex/Jenkinsfile` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
