```bash
grep -n 'LEGACY_DRIFT_CL208' /opt/cloud/azure/forge.bicep
sed -i 's|LEGACY_DRIFT_CL208|stgforgelf|g' /opt/cloud/azure/forge.bicep
cat /opt/cloud/azure/forge.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/forge.bicep` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL208`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
