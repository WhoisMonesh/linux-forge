```bash
grep -n 'legacy_runner_stage' /opt/gitops/jenkins/core/Jenkinsfile
sed -i 's|legacy_runner_stage|Build-core|g' /opt/gitops/jenkins/core/Jenkinsfile
cat /opt/gitops/jenkins/core/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/core/Jenkinsfile` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
