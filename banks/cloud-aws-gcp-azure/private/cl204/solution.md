```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/azure/ember.bicep
sed -i 's|temp-lifecycle-rule|stgemberlf|g' /opt/cloud/azure/ember.bicep
cat /opt/cloud/azure/ember.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/ember.bicep` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
