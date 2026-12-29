```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/azure/cloud.bicep
sed -i 's|temp-lifecycle-rule|stgcloudlf|g' /opt/cloud/azure/cloud.bicep
cat /opt/cloud/azure/cloud.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/cloud.bicep` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
