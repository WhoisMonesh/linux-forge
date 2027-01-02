```bash
grep -n 'legacy_runner_stage' /opt/gitops/jenkins/iron/Jenkinsfile
sed -i 's|legacy_runner_stage|Build-iron|g' /opt/gitops/jenkins/iron/Jenkinsfile
cat /opt/gitops/jenkins/iron/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/iron/Jenkinsfile` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
