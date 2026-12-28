```bash
grep -n 'LEGACY_DRIFT_CL226' /opt/cloud/azure/matrix.bicep
sed -i 's|LEGACY_DRIFT_CL226|stgmatrixlf|g' /opt/cloud/azure/matrix.bicep
cat /opt/cloud/azure/matrix.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/matrix.bicep` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL226`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
