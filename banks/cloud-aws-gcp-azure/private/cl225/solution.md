```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/azure/lunar.bicep
sed -i 's|temp-lifecycle-rule|stglunarlf|g' /opt/cloud/azure/lunar.bicep
cat /opt/cloud/azure/lunar.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/lunar.bicep` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
