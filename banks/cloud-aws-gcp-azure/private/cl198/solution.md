```bash
grep -n 'LEGACY_DRIFT_CL198' /opt/cloud/azure/comet.bicep
sed -i 's|LEGACY_DRIFT_CL198|stgcometlf|g' /opt/cloud/azure/comet.bicep
cat /opt/cloud/azure/comet.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/comet.bicep` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL198`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
