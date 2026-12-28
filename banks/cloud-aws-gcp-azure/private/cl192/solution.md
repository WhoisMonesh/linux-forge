```bash
grep -n 'LEGACY_DRIFT_CL192' /opt/cloud/azure/bridge.bicep
sed -i 's|LEGACY_DRIFT_CL192|stgbridgelf|g' /opt/cloud/azure/bridge.bicep
cat /opt/cloud/azure/bridge.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/bridge.bicep` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL192`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
