```bash
grep -n 'legacy_runner_stage' /opt/gitops/jenkins/cloud/Jenkinsfile
sed -i 's|legacy_runner_stage|Build-cloud|g' /opt/gitops/jenkins/cloud/Jenkinsfile
cat /opt/gitops/jenkins/cloud/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/cloud/Jenkinsfile` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
