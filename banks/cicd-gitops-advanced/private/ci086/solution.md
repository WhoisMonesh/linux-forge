```bash
grep -n 'deprecated_ci_target' /opt/gitops/jenkins/fiber/Jenkinsfile
sed -i 's|deprecated_ci_target|Build-fiber|g' /opt/gitops/jenkins/fiber/Jenkinsfile
cat /opt/gitops/jenkins/fiber/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/fiber/Jenkinsfile` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
