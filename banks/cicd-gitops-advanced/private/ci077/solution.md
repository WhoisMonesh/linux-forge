```bash
grep -n 'legacy_runner_stage' /opt/gitops/jenkins/cobalt/Jenkinsfile
sed -i 's|legacy_runner_stage|Build-cobalt|g' /opt/gitops/jenkins/cobalt/Jenkinsfile
cat /opt/gitops/jenkins/cobalt/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/cobalt/Jenkinsfile` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
