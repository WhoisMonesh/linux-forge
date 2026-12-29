```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/azure/harbor.bicep
sed -i 's|temp-lifecycle-rule|stgharborlf|g' /opt/cloud/azure/harbor.bicep
cat /opt/cloud/azure/harbor.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/harbor.bicep` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
