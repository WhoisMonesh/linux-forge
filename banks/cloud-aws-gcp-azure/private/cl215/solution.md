```bash
grep -n 'LEGACY_DRIFT_CL215' /opt/cloud/azure/horizon.bicep
sed -i 's|LEGACY_DRIFT_CL215|stghorizonlf|g' /opt/cloud/azure/horizon.bicep
cat /opt/cloud/azure/horizon.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/horizon.bicep` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL215`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
