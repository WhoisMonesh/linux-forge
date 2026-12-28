```bash
grep -n 'LEGACY_DRIFT_CL220' /opt/cloud/azure/kite.bicep
sed -i 's|LEGACY_DRIFT_CL220|stgkitelf|g' /opt/cloud/azure/kite.bicep
cat /opt/cloud/azure/kite.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/kite.bicep` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL220`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
