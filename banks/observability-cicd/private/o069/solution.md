```bash
grep -n 'LEGACY_DRIFT_O069' /opt/cicd/.github/workflows/dr-drill.yml
sed -i 's|LEGACY_DRIFT_O069|name: dr-drill|g' /opt/cicd/.github/workflows/dr-drill.yml
cat /opt/cicd/.github/workflows/dr-drill.yml
```

**Root cause & fix:** The pre-staged file `/opt/cicd/.github/workflows/dr-drill.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_O069`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
