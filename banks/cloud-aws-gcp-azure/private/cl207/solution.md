```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/azure/flare.bicep
sed -i 's|temp-lifecycle-rule|stgflarelf|g' /opt/cloud/azure/flare.bicep
cat /opt/cloud/azure/flare.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/flare.bicep` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
