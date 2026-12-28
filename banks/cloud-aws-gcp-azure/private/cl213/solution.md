```bash
grep -n 'LEGACY_DRIFT_CL213' /opt/cloud/azure/harbor.bicep
sed -i 's|LEGACY_DRIFT_CL213|stgharborlf|g' /opt/cloud/azure/harbor.bicep
cat /opt/cloud/azure/harbor.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/harbor.bicep` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL213`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
