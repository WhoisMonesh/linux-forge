```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/azure/meteor.bicep
sed -i 's|temp-lifecycle-rule|stgmeteorlf|g' /opt/cloud/azure/meteor.bicep
cat /opt/cloud/azure/meteor.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/meteor.bicep` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
