```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/azure/granite.bicep
sed -i 's|temp-lifecycle-rule|stggranitelf|g' /opt/cloud/azure/granite.bicep
cat /opt/cloud/azure/granite.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/granite.bicep` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
