```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/azure/apex.bicep
sed -i 's|temp-lifecycle-rule|stgapexlf|g' /opt/cloud/azure/apex.bicep
cat /opt/cloud/azure/apex.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/apex.bicep` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
