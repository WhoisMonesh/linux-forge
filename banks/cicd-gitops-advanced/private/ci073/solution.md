```bash
grep -n 'legacy_runner_stage' /opt/gitops/jenkins/carbon/Jenkinsfile
sed -i 's|legacy_runner_stage|Build-carbon|g' /opt/gitops/jenkins/carbon/Jenkinsfile
cat /opt/gitops/jenkins/carbon/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/carbon/Jenkinsfile` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
