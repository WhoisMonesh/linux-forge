```bash
grep -n 'legacy_runner_stage' /opt/gitops/jenkins/gamma/Jenkinsfile
sed -i 's|legacy_runner_stage|Build-gamma|g' /opt/gitops/jenkins/gamma/Jenkinsfile
cat /opt/gitops/jenkins/gamma/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/gamma/Jenkinsfile` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
