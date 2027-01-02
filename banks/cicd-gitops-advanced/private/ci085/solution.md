```bash
grep -n 'legacy_runner_stage' /opt/gitops/jenkins/falcon/Jenkinsfile
sed -i 's|legacy_runner_stage|Build-falcon|g' /opt/gitops/jenkins/falcon/Jenkinsfile
cat /opt/gitops/jenkins/falcon/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/falcon/Jenkinsfile` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
