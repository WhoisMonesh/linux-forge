```bash
grep -n 'legacy_runner_stage' /opt/gitops/jenkins/forge/Jenkinsfile
sed -i 's|legacy_runner_stage|Build-forge|g' /opt/gitops/jenkins/forge/Jenkinsfile
cat /opt/gitops/jenkins/forge/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/forge/Jenkinsfile` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
