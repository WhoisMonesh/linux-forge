```bash
grep -n 'LEGACY_DRIFT_O050' /opt/cicd/.github/workflows/java-maven-ci.yml
sed -i 's|LEGACY_DRIFT_O050|name: java-maven-ci|g' /opt/cicd/.github/workflows/java-maven-ci.yml
cat /opt/cicd/.github/workflows/java-maven-ci.yml
```

**Root cause & fix:** The pre-staged file `/opt/cicd/.github/workflows/java-maven-ci.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_O050`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
