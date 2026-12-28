```bash
grep -n 'LEGACY_DRIFT_CL184' /opt/cloud/azure/delta.bicep
sed -i 's|LEGACY_DRIFT_CL184|stgdeltalf|g' /opt/cloud/azure/delta.bicep
cat /opt/cloud/azure/delta.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/delta.bicep` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL184`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
