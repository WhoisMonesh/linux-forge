```bash
grep -n 'legacy_runner_stage' /opt/gitops/jenkins/lens/Jenkinsfile
sed -i 's|legacy_runner_stage|Build-lens|g' /opt/gitops/jenkins/lens/Jenkinsfile
cat /opt/gitops/jenkins/lens/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/lens/Jenkinsfile` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
