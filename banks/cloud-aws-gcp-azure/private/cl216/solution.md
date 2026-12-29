```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/azure/iron.bicep
sed -i 's|temp-lifecycle-rule|stgironlf|g' /opt/cloud/azure/iron.bicep
cat /opt/cloud/azure/iron.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/iron.bicep` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
