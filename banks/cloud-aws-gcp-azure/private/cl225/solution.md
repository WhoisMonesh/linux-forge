```bash
grep -n 'LEGACY_DRIFT_CL225' /opt/cloud/azure/lunar.bicep
sed -i 's|LEGACY_DRIFT_CL225|stglunarlf|g' /opt/cloud/azure/lunar.bicep
cat /opt/cloud/azure/lunar.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/lunar.bicep` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL225`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
