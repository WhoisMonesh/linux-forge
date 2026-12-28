```bash
grep -n 'LEGACY_DRIFT_CL203' /opt/cloud/azure/edge.bicep
sed -i 's|LEGACY_DRIFT_CL203|stgedgelf|g' /opt/cloud/azure/edge.bicep
cat /opt/cloud/azure/edge.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/edge.bicep` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL203`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
