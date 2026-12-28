```bash
grep -n 'LEGACY_DRIFT_CL188' /opt/cloud/azure/omega.bicep
sed -i 's|LEGACY_DRIFT_CL188|stgomegalf|g' /opt/cloud/azure/omega.bicep
cat /opt/cloud/azure/omega.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/omega.bicep` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL188`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
