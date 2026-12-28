```bash
grep -n 'LEGACY_DRIFT_CL199' /opt/cloud/azure/core.bicep
sed -i 's|LEGACY_DRIFT_CL199|stgcorelf|g' /opt/cloud/azure/core.bicep
cat /opt/cloud/azure/core.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/core.bicep` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL199`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
