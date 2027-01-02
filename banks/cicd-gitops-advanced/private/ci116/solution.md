```bash
grep -n 'legacy_runner_stage' /opt/gitops/jenkins/onyx/Jenkinsfile
sed -i 's|legacy_runner_stage|Build-onyx|g' /opt/gitops/jenkins/onyx/Jenkinsfile
cat /opt/gitops/jenkins/onyx/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/onyx/Jenkinsfile` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
