```bash
grep -n 'LEGACY_DRIFT_CL191' /opt/cloud/azure/beacon.bicep
sed -i 's|LEGACY_DRIFT_CL191|stgbeaconlf|g' /opt/cloud/azure/beacon.bicep
cat /opt/cloud/azure/beacon.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/beacon.bicep` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL191`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
