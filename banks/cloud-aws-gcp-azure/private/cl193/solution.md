```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/azure/carbon.bicep
sed -i 's|temp-lifecycle-rule|stgcarbonlf|g' /opt/cloud/azure/carbon.bicep
cat /opt/cloud/azure/carbon.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/carbon.bicep` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
