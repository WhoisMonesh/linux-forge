```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/azure/delta.bicep
sed -i 's|temp-lifecycle-rule|stgdeltalf|g' /opt/cloud/azure/delta.bicep
cat /opt/cloud/azure/delta.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/delta.bicep` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
