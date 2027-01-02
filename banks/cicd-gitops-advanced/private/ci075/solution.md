```bash
grep -n 'legacy_runner_stage' /opt/gitops/jenkins/cipher/Jenkinsfile
sed -i 's|legacy_runner_stage|Build-cipher|g' /opt/gitops/jenkins/cipher/Jenkinsfile
cat /opt/gitops/jenkins/cipher/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/cipher/Jenkinsfile` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
