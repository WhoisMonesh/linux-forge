```bash
grep -n 'LEGACY_DRIFT_CL196' /opt/cloud/azure/cloud.bicep
sed -i 's|LEGACY_DRIFT_CL196|stgcloudlf|g' /opt/cloud/azure/cloud.bicep
cat /opt/cloud/azure/cloud.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/cloud.bicep` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL196`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
