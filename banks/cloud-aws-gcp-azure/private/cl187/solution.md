```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/azure/theta.bicep
sed -i 's|temp-lifecycle-rule|stgthetalf|g' /opt/cloud/azure/theta.bicep
cat /opt/cloud/azure/theta.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/theta.bicep` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
