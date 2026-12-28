```bash
grep -n 'LEGACY_DRIFT_CL186' /opt/cloud/azure/zeta.bicep
sed -i 's|LEGACY_DRIFT_CL186|stgzetalf|g' /opt/cloud/azure/zeta.bicep
cat /opt/cloud/azure/zeta.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/zeta.bicep` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL186`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
