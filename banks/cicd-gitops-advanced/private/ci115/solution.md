```bash
grep -n 'legacy_runner_stage' /opt/gitops/jenkins/oasis/Jenkinsfile
sed -i 's|legacy_runner_stage|Build-oasis|g' /opt/gitops/jenkins/oasis/Jenkinsfile
cat /opt/gitops/jenkins/oasis/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/oasis/Jenkinsfile` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
