```bash
grep -n 'deprecated_ci_target' /opt/gitops/jenkins/carbon/Jenkinsfile
sed -i 's|deprecated_ci_target|Build-carbon|g' /opt/gitops/jenkins/carbon/Jenkinsfile
cat /opt/gitops/jenkins/carbon/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/carbon/Jenkinsfile` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
