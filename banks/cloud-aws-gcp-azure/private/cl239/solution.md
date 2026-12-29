```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/azure/oxide.bicep
sed -i 's|temp-lifecycle-rule|stgoxidelf|g' /opt/cloud/azure/oxide.bicep
cat /opt/cloud/azure/oxide.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/oxide.bicep` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
