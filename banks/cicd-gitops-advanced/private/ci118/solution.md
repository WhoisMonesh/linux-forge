```bash
grep -n 'legacy_runner_stage' /opt/gitops/jenkins/origin/Jenkinsfile
sed -i 's|legacy_runner_stage|Build-origin|g' /opt/gitops/jenkins/origin/Jenkinsfile
cat /opt/gitops/jenkins/origin/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/origin/Jenkinsfile` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
