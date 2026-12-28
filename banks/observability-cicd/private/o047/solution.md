```bash
grep -n 'LEGACY_DRIFT_O047' /opt/cicd/.github/workflows/node-lint-build.yml
sed -i 's|LEGACY_DRIFT_O047|name: node-lint-build|g' /opt/cicd/.github/workflows/node-lint-build.yml
cat /opt/cicd/.github/workflows/node-lint-build.yml
```

**Root cause & fix:** The pre-staged file `/opt/cicd/.github/workflows/node-lint-build.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_O047`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
