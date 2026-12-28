```bash
grep -n 'LEGACY_DRIFT_CI102' /opt/gitops/jenkins/lattice/Jenkinsfile
sed -i 's|LEGACY_DRIFT_CI102|Build-lattice|g' /opt/gitops/jenkins/lattice/Jenkinsfile
cat /opt/gitops/jenkins/lattice/Jenkinsfile
```

**Root cause & fix:** The pre-staged file `/opt/gitops/jenkins/lattice/Jenkinsfile` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI102`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
