```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/azure/helix.bicep
sed -i 's|temp-lifecycle-rule|stghelixlf|g' /opt/cloud/azure/helix.bicep
cat /opt/cloud/azure/helix.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/helix.bicep` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
