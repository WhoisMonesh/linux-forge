```bash
grep -n 'legacy_runner_stage' /opt/gitops/jenkins/theta/Jenkinsfile
sed -i 's|legacy_runner_stage|Build-theta|g' /opt/gitops/jenkins/theta/Jenkinsfile
cat /opt/gitops/jenkins/theta/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/theta/Jenkinsfile` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
