```bash
grep -n 'legacy_runner_stage' /opt/gitops/jenkins/nova/Jenkinsfile
sed -i 's|legacy_runner_stage|Build-nova|g' /opt/gitops/jenkins/nova/Jenkinsfile
cat /opt/gitops/jenkins/nova/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/nova/Jenkinsfile` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
