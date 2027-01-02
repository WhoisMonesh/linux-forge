```bash
grep -n 'legacy_runner_stage' /opt/gitops/jenkins/helix/Jenkinsfile
sed -i 's|legacy_runner_stage|Build-helix|g' /opt/gitops/jenkins/helix/Jenkinsfile
cat /opt/gitops/jenkins/helix/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/helix/Jenkinsfile` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
