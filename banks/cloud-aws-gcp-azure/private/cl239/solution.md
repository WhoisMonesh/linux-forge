```bash
grep -n 'LEGACY_DRIFT_CL239' /opt/cloud/azure/oxide.bicep
sed -i 's|LEGACY_DRIFT_CL239|stgoxidelf|g' /opt/cloud/azure/oxide.bicep
cat /opt/cloud/azure/oxide.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/oxide.bicep` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL239`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
