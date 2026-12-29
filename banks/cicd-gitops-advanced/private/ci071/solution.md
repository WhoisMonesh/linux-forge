```bash
grep -n 'deprecated_ci_target' /opt/gitops/jenkins/beacon/Jenkinsfile
sed -i 's|deprecated_ci_target|Build-beacon|g' /opt/gitops/jenkins/beacon/Jenkinsfile
cat /opt/gitops/jenkins/beacon/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/beacon/Jenkinsfile` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
