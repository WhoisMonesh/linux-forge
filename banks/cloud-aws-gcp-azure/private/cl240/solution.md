```bash
grep -n 'LEGACY_DRIFT_CL240' /opt/cloud/azure/peak.bicep
sed -i 's|LEGACY_DRIFT_CL240|stgpeaklf|g' /opt/cloud/azure/peak.bicep
cat /opt/cloud/azure/peak.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/peak.bicep` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL240`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
