```bash
grep -n 'legacy_runner_stage' /opt/gitops/jenkins/oxide/Jenkinsfile
sed -i 's|legacy_runner_stage|Build-oxide|g' /opt/gitops/jenkins/oxide/Jenkinsfile
cat /opt/gitops/jenkins/oxide/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/oxide/Jenkinsfile` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
