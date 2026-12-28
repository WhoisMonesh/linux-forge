```bash
grep -n 'LEGACY_DRIFT_CL229' /opt/cloud/azure/mesh.bicep
sed -i 's|LEGACY_DRIFT_CL229|stgmeshlf|g' /opt/cloud/azure/mesh.bicep
cat /opt/cloud/azure/mesh.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/mesh.bicep` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL229`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
