```bash
grep -n 'legacy_runner_stage' /opt/gitops/jenkins/glide/Jenkinsfile
sed -i 's|legacy_runner_stage|Build-glide|g' /opt/gitops/jenkins/glide/Jenkinsfile
cat /opt/gitops/jenkins/glide/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/glide/Jenkinsfile` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
