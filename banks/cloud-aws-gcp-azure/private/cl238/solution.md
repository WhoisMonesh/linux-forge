```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/azure/origin.bicep
sed -i 's|temp-lifecycle-rule|stgoriginlf|g' /opt/cloud/azure/origin.bicep
cat /opt/cloud/azure/origin.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/origin.bicep` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
