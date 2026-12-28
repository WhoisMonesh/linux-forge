```bash
grep -n 'LEGACY_DRIFT_CL212' /opt/cloud/azure/granite.bicep
sed -i 's|LEGACY_DRIFT_CL212|stggranitelf|g' /opt/cloud/azure/granite.bicep
cat /opt/cloud/azure/granite.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/granite.bicep` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL212`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
