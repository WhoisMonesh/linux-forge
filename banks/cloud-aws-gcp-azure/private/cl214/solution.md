```bash
grep -n 'LEGACY_DRIFT_CL214' /opt/cloud/azure/helix.bicep
sed -i 's|LEGACY_DRIFT_CL214|stghelixlf|g' /opt/cloud/azure/helix.bicep
cat /opt/cloud/azure/helix.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/helix.bicep` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL214`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
