```bash
grep -n 'LEGACY_DRIFT_CL238' /opt/cloud/azure/origin.bicep
sed -i 's|LEGACY_DRIFT_CL238|stgoriginlf|g' /opt/cloud/azure/origin.bicep
cat /opt/cloud/azure/origin.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/origin.bicep` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL238`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
