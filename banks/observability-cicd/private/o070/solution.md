```bash
grep -n 'LEGACY_DRIFT_O070' /opt/cicd/.github/workflows/pr-preview.yml
sed -i 's|LEGACY_DRIFT_O070|name: pr-preview|g' /opt/cicd/.github/workflows/pr-preview.yml
cat /opt/cicd/.github/workflows/pr-preview.yml
```

**Root cause & fix:** The pre-staged file `/opt/cicd/.github/workflows/pr-preview.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_O070`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
