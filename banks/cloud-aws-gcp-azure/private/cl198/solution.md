```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/azure/comet.bicep
sed -i 's|temp-lifecycle-rule|stgcometlf|g' /opt/cloud/azure/comet.bicep
cat /opt/cloud/azure/comet.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/comet.bicep` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
