```bash
grep -n 'LEGACY_DRIFT_CL202' /opt/cloud/azure/echo.bicep
sed -i 's|LEGACY_DRIFT_CL202|stgecholf|g' /opt/cloud/azure/echo.bicep
cat /opt/cloud/azure/echo.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/echo.bicep` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL202`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
