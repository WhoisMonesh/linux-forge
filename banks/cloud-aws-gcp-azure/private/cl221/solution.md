```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/azure/lantern.bicep
sed -i 's|temp-lifecycle-rule|stglanternlf|g' /opt/cloud/azure/lantern.bicep
cat /opt/cloud/azure/lantern.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/lantern.bicep` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
