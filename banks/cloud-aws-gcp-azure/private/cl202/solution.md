```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/azure/echo.bicep
sed -i 's|temp-lifecycle-rule|stgecholf|g' /opt/cloud/azure/echo.bicep
cat /opt/cloud/azure/echo.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/echo.bicep` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
