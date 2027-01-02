```bash
grep -n 'legacy_runner_stage' /opt/gitops/jenkins/beta/Jenkinsfile
sed -i 's|legacy_runner_stage|Build-beta|g' /opt/gitops/jenkins/beta/Jenkinsfile
cat /opt/gitops/jenkins/beta/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/beta/Jenkinsfile` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
