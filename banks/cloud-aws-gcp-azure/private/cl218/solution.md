```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/azure/jet.bicep
sed -i 's|temp-lifecycle-rule|stgjetlf|g' /opt/cloud/azure/jet.bicep
cat /opt/cloud/azure/jet.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/jet.bicep` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
