```bash
grep -n 'legacy_runner_stage' /opt/gitops/jenkins/orbit/Jenkinsfile
sed -i 's|legacy_runner_stage|Build-orbit|g' /opt/gitops/jenkins/orbit/Jenkinsfile
cat /opt/gitops/jenkins/orbit/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/orbit/Jenkinsfile` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
