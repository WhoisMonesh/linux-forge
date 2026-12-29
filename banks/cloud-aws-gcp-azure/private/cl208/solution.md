```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/azure/forge.bicep
sed -i 's|temp-lifecycle-rule|stgforgelf|g' /opt/cloud/azure/forge.bicep
cat /opt/cloud/azure/forge.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/forge.bicep` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
