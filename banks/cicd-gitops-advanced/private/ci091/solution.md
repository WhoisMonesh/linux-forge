```bash
grep -n 'LEGACY_DRIFT_CI091' /opt/gitops/jenkins/glide/Jenkinsfile
sed -i 's|LEGACY_DRIFT_CI091|Build-glide|g' /opt/gitops/jenkins/glide/Jenkinsfile
cat /opt/gitops/jenkins/glide/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/glide/Jenkinsfile` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI091`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
