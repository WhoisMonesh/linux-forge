```bash
grep -n 'legacy_runner_stage' /opt/gitops/jenkins/nexus/Jenkinsfile
sed -i 's|legacy_runner_stage|Build-nexus|g' /opt/gitops/jenkins/nexus/Jenkinsfile
cat /opt/gitops/jenkins/nexus/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/nexus/Jenkinsfile` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
