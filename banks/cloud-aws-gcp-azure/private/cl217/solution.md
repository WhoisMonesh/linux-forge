```bash
grep -n 'LEGACY_DRIFT_CL217' /opt/cloud/azure/jade.bicep
sed -i 's|LEGACY_DRIFT_CL217|stgjadelf|g' /opt/cloud/azure/jade.bicep
cat /opt/cloud/azure/jade.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/jade.bicep` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL217`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
