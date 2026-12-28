```bash
grep -n 'LEGACY_DRIFT_CL201' /opt/cloud/azure/drift.bicep
sed -i 's|LEGACY_DRIFT_CL201|stgdriftlf|g' /opt/cloud/azure/drift.bicep
cat /opt/cloud/azure/drift.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/drift.bicep` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL201`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
