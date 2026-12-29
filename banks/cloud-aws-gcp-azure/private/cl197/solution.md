```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/azure/cobalt.bicep
sed -i 's|temp-lifecycle-rule|stgcobaltlf|g' /opt/cloud/azure/cobalt.bicep
cat /opt/cloud/azure/cobalt.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/cobalt.bicep` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
