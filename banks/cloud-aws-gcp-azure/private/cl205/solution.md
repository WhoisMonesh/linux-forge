```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/azure/falcon.bicep
sed -i 's|temp-lifecycle-rule|stgfalconlf|g' /opt/cloud/azure/falcon.bicep
cat /opt/cloud/azure/falcon.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/falcon.bicep` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
