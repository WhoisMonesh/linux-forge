```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/azure/gamma.bicep
sed -i 's|temp-lifecycle-rule|stggammalf|g' /opt/cloud/azure/gamma.bicep
cat /opt/cloud/azure/gamma.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/gamma.bicep` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
