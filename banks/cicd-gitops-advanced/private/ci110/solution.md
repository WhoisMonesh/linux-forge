```bash
grep -n 'deprecated_ci_target' /opt/gitops/jenkins/meteor/Jenkinsfile
sed -i 's|deprecated_ci_target|Build-meteor|g' /opt/gitops/jenkins/meteor/Jenkinsfile
cat /opt/gitops/jenkins/meteor/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/meteor/Jenkinsfile` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
