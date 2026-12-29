```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/azure/legacy.bicep
sed -i 's|temp-lifecycle-rule|stglegacylf|g' /opt/cloud/azure/legacy.bicep
cat /opt/cloud/azure/legacy.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/legacy.bicep` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
