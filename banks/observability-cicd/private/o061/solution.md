```bash
grep -n 'LEGACY_DRIFT_O061' /opt/cicd/.github/workflows/nightly-e2e.yml
sed -i 's|LEGACY_DRIFT_O061|name: nightly-e2e|g' /opt/cicd/.github/workflows/nightly-e2e.yml
cat /opt/cicd/.github/workflows/nightly-e2e.yml
```

**Root cause & fix:** The pre-staged file `/opt/cicd/.github/workflows/nightly-e2e.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_O061`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
