```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/azure/nimbus.bicep
sed -i 's|temp-lifecycle-rule|stgnimbuslf|g' /opt/cloud/azure/nimbus.bicep
cat /opt/cloud/azure/nimbus.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/nimbus.bicep` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
