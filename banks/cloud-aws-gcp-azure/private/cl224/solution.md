```bash
grep -n 'LEGACY_DRIFT_CL224' /opt/cloud/azure/lens.bicep
sed -i 's|LEGACY_DRIFT_CL224|stglenslf|g' /opt/cloud/azure/lens.bicep
cat /opt/cloud/azure/lens.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/lens.bicep` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL224`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
