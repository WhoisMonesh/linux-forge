```bash
grep -n 'LEGACY_DRIFT_CL216' /opt/cloud/azure/iron.bicep
sed -i 's|LEGACY_DRIFT_CL216|stgironlf|g' /opt/cloud/azure/iron.bicep
cat /opt/cloud/azure/iron.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/iron.bicep` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL216`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
