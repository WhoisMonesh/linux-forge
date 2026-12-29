```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/azure/lens.bicep
sed -i 's|temp-lifecycle-rule|stglenslf|g' /opt/cloud/azure/lens.bicep
cat /opt/cloud/azure/lens.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/lens.bicep` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
