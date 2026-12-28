```bash
grep -n 'LEGACY_DRIFT_CL227' /opt/cloud/azure/meadow.bicep
sed -i 's|LEGACY_DRIFT_CL227|stgmeadowlf|g' /opt/cloud/azure/meadow.bicep
cat /opt/cloud/azure/meadow.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/meadow.bicep` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL227`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
