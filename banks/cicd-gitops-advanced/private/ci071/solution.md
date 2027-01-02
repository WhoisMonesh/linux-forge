```bash
grep -n 'legacy_runner_stage' /opt/gitops/jenkins/beacon/Jenkinsfile
sed -i 's|legacy_runner_stage|Build-beacon|g' /opt/gitops/jenkins/beacon/Jenkinsfile
cat /opt/gitops/jenkins/beacon/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/beacon/Jenkinsfile` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
