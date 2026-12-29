```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/azure/cedar.bicep
sed -i 's|temp-lifecycle-rule|stgcedarlf|g' /opt/cloud/azure/cedar.bicep
cat /opt/cloud/azure/cedar.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/cedar.bicep` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
