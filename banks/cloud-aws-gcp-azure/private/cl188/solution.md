```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/azure/omega.bicep
sed -i 's|temp-lifecycle-rule|stgomegalf|g' /opt/cloud/azure/omega.bicep
cat /opt/cloud/azure/omega.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/omega.bicep` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
