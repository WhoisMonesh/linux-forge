```bash
grep -n 'legacy_runner_stage' /opt/gitops/jenkins/matrix/Jenkinsfile
sed -i 's|legacy_runner_stage|Build-matrix|g' /opt/gitops/jenkins/matrix/Jenkinsfile
cat /opt/gitops/jenkins/matrix/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/matrix/Jenkinsfile` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
