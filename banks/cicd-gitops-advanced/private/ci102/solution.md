```bash
grep -n 'deprecated_ci_target' /opt/gitops/jenkins/lattice/Jenkinsfile
sed -i 's|deprecated_ci_target|Build-lattice|g' /opt/gitops/jenkins/lattice/Jenkinsfile
cat /opt/gitops/jenkins/lattice/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/lattice/Jenkinsfile` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
