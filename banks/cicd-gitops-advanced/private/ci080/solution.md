```bash
grep -n 'legacy_runner_stage' /opt/gitops/jenkins/crown/Jenkinsfile
sed -i 's|legacy_runner_stage|Build-crown|g' /opt/gitops/jenkins/crown/Jenkinsfile
cat /opt/gitops/jenkins/crown/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/crown/Jenkinsfile` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
