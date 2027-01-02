```bash
grep -n 'legacy_runner_stage' /opt/gitops/jenkins/delta/Jenkinsfile
sed -i 's|legacy_runner_stage|Build-delta|g' /opt/gitops/jenkins/delta/Jenkinsfile
cat /opt/gitops/jenkins/delta/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/delta/Jenkinsfile` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
