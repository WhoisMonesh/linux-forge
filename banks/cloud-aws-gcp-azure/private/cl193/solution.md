```bash
grep -n 'LEGACY_DRIFT_CL193' /opt/cloud/azure/carbon.bicep
sed -i 's|LEGACY_DRIFT_CL193|stgcarbonlf|g' /opt/cloud/azure/carbon.bicep
cat /opt/cloud/azure/carbon.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/carbon.bicep` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL193`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
