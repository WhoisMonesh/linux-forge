```bash
grep -n 'LEGACY_DRIFT_CL232' /opt/cloud/azure/nimbus.bicep
sed -i 's|LEGACY_DRIFT_CL232|stgnimbuslf|g' /opt/cloud/azure/nimbus.bicep
cat /opt/cloud/azure/nimbus.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/nimbus.bicep` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL232`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
