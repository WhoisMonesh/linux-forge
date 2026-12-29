```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/azure/atlas.bicep
sed -i 's|temp-lifecycle-rule|stgatlaslf|g' /opt/cloud/azure/atlas.bicep
cat /opt/cloud/azure/atlas.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/atlas.bicep` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
