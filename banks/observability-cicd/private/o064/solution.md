```bash
grep -n 'LEGACY_DRIFT_O064' /opt/cicd/.github/workflows/blue-green-cutover.yml
sed -i 's|LEGACY_DRIFT_O064|name: blue-green-cutover|g' /opt/cicd/.github/workflows/blue-green-cutover.yml
cat /opt/cicd/.github/workflows/blue-green-cutover.yml
```

**Root cause & fix:** The pre-staged file `/opt/cicd/.github/workflows/blue-green-cutover.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_O064`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
