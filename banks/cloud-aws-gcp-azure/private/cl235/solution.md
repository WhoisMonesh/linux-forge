```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/azure/oasis.bicep
sed -i 's|temp-lifecycle-rule|stgoasislf|g' /opt/cloud/azure/oasis.bicep
cat /opt/cloud/azure/oasis.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/oasis.bicep` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
