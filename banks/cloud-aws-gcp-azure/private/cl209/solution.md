```bash
grep -n 'LEGACY_DRIFT_CL209' /opt/cloud/azure/frost.bicep
sed -i 's|LEGACY_DRIFT_CL209|stgfrostlf|g' /opt/cloud/azure/frost.bicep
cat /opt/cloud/azure/frost.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/frost.bicep` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL209`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
