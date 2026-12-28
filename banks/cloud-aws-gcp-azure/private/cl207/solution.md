```bash
grep -n 'LEGACY_DRIFT_CL207' /opt/cloud/azure/flare.bicep
sed -i 's|LEGACY_DRIFT_CL207|stgflarelf|g' /opt/cloud/azure/flare.bicep
cat /opt/cloud/azure/flare.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/flare.bicep` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL207`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
