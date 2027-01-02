```bash
grep -n 'legacy_runner_stage' /opt/gitops/jenkins/lantern/Jenkinsfile
sed -i 's|legacy_runner_stage|Build-lantern|g' /opt/gitops/jenkins/lantern/Jenkinsfile
cat /opt/gitops/jenkins/lantern/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/lantern/Jenkinsfile` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
