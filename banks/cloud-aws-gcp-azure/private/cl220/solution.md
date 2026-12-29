```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/azure/kite.bicep
sed -i 's|temp-lifecycle-rule|stgkitelf|g' /opt/cloud/azure/kite.bicep
cat /opt/cloud/azure/kite.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/kite.bicep` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
