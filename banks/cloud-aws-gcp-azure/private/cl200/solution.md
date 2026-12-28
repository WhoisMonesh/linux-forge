```bash
grep -n 'LEGACY_DRIFT_CL200' /opt/cloud/azure/crown.bicep
sed -i 's|LEGACY_DRIFT_CL200|stgcrownlf|g' /opt/cloud/azure/crown.bicep
cat /opt/cloud/azure/crown.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/crown.bicep` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL200`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
