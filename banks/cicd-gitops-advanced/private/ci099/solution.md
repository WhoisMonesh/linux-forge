```bash
grep -n 'legacy_runner_stage' /opt/gitops/jenkins/kernel/Jenkinsfile
sed -i 's|legacy_runner_stage|Build-kernel|g' /opt/gitops/jenkins/kernel/Jenkinsfile
cat /opt/gitops/jenkins/kernel/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/kernel/Jenkinsfile` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
