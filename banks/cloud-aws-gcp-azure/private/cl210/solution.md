```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/azure/fusion.bicep
sed -i 's|temp-lifecycle-rule|stgfusionlf|g' /opt/cloud/azure/fusion.bicep
cat /opt/cloud/azure/fusion.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/fusion.bicep` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
