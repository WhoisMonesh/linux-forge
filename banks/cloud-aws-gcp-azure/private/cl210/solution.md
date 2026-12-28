```bash
grep -n 'LEGACY_DRIFT_CL210' /opt/cloud/azure/fusion.bicep
sed -i 's|LEGACY_DRIFT_CL210|stgfusionlf|g' /opt/cloud/azure/fusion.bicep
cat /opt/cloud/azure/fusion.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/fusion.bicep` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL210`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
