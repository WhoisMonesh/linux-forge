```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/azure/horizon.bicep
sed -i 's|temp-lifecycle-rule|stghorizonlf|g' /opt/cloud/azure/horizon.bicep
cat /opt/cloud/azure/horizon.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/horizon.bicep` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
