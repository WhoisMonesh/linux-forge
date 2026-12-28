```bash
grep -n 'LEGACY_DRIFT_CL234' /opt/cloud/azure/nova.bicep
sed -i 's|LEGACY_DRIFT_CL234|stgnovalf|g' /opt/cloud/azure/nova.bicep
cat /opt/cloud/azure/nova.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/nova.bicep` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL234`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
