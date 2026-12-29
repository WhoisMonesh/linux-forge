```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/azure/edge.bicep
sed -i 's|temp-lifecycle-rule|stgedgelf|g' /opt/cloud/azure/edge.bicep
cat /opt/cloud/azure/edge.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/edge.bicep` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
