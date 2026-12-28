```bash
grep -n 'LEGACY_DRIFT_CL218' /opt/cloud/azure/jet.bicep
sed -i 's|LEGACY_DRIFT_CL218|stgjetlf|g' /opt/cloud/azure/jet.bicep
cat /opt/cloud/azure/jet.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/jet.bicep` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL218`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
