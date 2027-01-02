```bash
grep -n 'legacy_runner_stage' /opt/gitops/jenkins/ember/Jenkinsfile
sed -i 's|legacy_runner_stage|Build-ember|g' /opt/gitops/jenkins/ember/Jenkinsfile
cat /opt/gitops/jenkins/ember/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/ember/Jenkinsfile` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
