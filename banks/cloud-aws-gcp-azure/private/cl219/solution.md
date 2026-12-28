```bash
grep -n 'LEGACY_DRIFT_CL219' /opt/cloud/azure/kernel.bicep
sed -i 's|LEGACY_DRIFT_CL219|stgkernellf|g' /opt/cloud/azure/kernel.bicep
cat /opt/cloud/azure/kernel.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/kernel.bicep` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL219`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
