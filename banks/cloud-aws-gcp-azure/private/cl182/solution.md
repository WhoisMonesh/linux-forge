```bash
grep -n 'LEGACY_DRIFT_CL182' /opt/cloud/azure/beta.bicep
sed -i 's|LEGACY_DRIFT_CL182|stgbetalf|g' /opt/cloud/azure/beta.bicep
cat /opt/cloud/azure/beta.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/beta.bicep` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL182`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
