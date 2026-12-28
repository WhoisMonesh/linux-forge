```bash
grep -n 'LEGACY_DRIFT_CL187' /opt/cloud/azure/theta.bicep
sed -i 's|LEGACY_DRIFT_CL187|stgthetalf|g' /opt/cloud/azure/theta.bicep
cat /opt/cloud/azure/theta.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/theta.bicep` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL187`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
