```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/azure/meadow.bicep
sed -i 's|temp-lifecycle-rule|stgmeadowlf|g' /opt/cloud/azure/meadow.bicep
cat /opt/cloud/azure/meadow.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/meadow.bicep` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
