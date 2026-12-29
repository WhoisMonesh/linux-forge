```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/azure/beta.bicep
sed -i 's|temp-lifecycle-rule|stgbetalf|g' /opt/cloud/azure/beta.bicep
cat /opt/cloud/azure/beta.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/beta.bicep` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
