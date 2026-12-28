```bash
grep -n 'LEGACY_DRIFT_CL189' /opt/cloud/azure/apex.bicep
sed -i 's|LEGACY_DRIFT_CL189|stgapexlf|g' /opt/cloud/azure/apex.bicep
cat /opt/cloud/azure/apex.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/apex.bicep` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL189`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
