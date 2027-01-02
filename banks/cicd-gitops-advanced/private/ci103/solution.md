```bash
grep -n 'legacy_runner_stage' /opt/gitops/jenkins/legacy/Jenkinsfile
sed -i 's|legacy_runner_stage|Build-legacy|g' /opt/gitops/jenkins/legacy/Jenkinsfile
cat /opt/gitops/jenkins/legacy/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/legacy/Jenkinsfile` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
