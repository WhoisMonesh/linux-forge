```bash
grep -n 'LEGACY_DRIFT_O062' /opt/cicd/.github/workflows/perf-k6.yml
sed -i 's|LEGACY_DRIFT_O062|name: perf-k6|g' /opt/cicd/.github/workflows/perf-k6.yml
cat /opt/cicd/.github/workflows/perf-k6.yml
```

**Root cause & fix:** The pre-staged file `/opt/cicd/.github/workflows/perf-k6.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_O062`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
