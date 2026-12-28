```bash
grep -n 'LEGACY_DRIFT_CL228' /opt/cloud/azure/mercury.bicep
sed -i 's|LEGACY_DRIFT_CL228|stgmercurylf|g' /opt/cloud/azure/mercury.bicep
cat /opt/cloud/azure/mercury.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/mercury.bicep` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL228`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
