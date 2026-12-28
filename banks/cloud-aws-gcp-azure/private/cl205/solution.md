```bash
grep -n 'LEGACY_DRIFT_CL205' /opt/cloud/azure/falcon.bicep
sed -i 's|LEGACY_DRIFT_CL205|stgfalconlf|g' /opt/cloud/azure/falcon.bicep
cat /opt/cloud/azure/falcon.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/falcon.bicep` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL205`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
