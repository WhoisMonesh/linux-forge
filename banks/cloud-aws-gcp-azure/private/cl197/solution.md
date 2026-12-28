```bash
grep -n 'LEGACY_DRIFT_CL197' /opt/cloud/azure/cobalt.bicep
sed -i 's|LEGACY_DRIFT_CL197|stgcobaltlf|g' /opt/cloud/azure/cobalt.bicep
cat /opt/cloud/azure/cobalt.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/cobalt.bicep` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL197`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
