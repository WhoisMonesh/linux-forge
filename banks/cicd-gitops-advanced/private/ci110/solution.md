```bash
grep -n 'legacy_runner_stage' /opt/gitops/jenkins/meteor/Jenkinsfile
sed -i 's|legacy_runner_stage|Build-meteor|g' /opt/gitops/jenkins/meteor/Jenkinsfile
cat /opt/gitops/jenkins/meteor/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/meteor/Jenkinsfile` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
