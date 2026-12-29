```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/azure/crown.bicep
sed -i 's|temp-lifecycle-rule|stgcrownlf|g' /opt/cloud/azure/crown.bicep
cat /opt/cloud/azure/crown.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/crown.bicep` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
