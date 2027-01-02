```bash
grep -n 'legacy_runner_stage' /opt/gitops/jenkins/fiber/Jenkinsfile
sed -i 's|legacy_runner_stage|Build-fiber|g' /opt/gitops/jenkins/fiber/Jenkinsfile
cat /opt/gitops/jenkins/fiber/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/fiber/Jenkinsfile` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
