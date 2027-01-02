```bash
grep -n 'legacy_runner_stage' /opt/gitops/jenkins/atlas/Jenkinsfile
sed -i 's|legacy_runner_stage|Build-atlas|g' /opt/gitops/jenkins/atlas/Jenkinsfile
cat /opt/gitops/jenkins/atlas/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/atlas/Jenkinsfile` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
