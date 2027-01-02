```bash
grep -n 'legacy_runner_stage' /opt/gitops/jenkins/zeta/Jenkinsfile
sed -i 's|legacy_runner_stage|Build-zeta|g' /opt/gitops/jenkins/zeta/Jenkinsfile
cat /opt/gitops/jenkins/zeta/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/zeta/Jenkinsfile` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
