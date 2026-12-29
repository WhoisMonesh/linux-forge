```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/azure/core.bicep
sed -i 's|temp-lifecycle-rule|stgcorelf|g' /opt/cloud/azure/core.bicep
cat /opt/cloud/azure/core.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/core.bicep` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
