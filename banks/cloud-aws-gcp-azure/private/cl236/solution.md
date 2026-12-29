```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/azure/onyx.bicep
sed -i 's|temp-lifecycle-rule|stgonyxlf|g' /opt/cloud/azure/onyx.bicep
cat /opt/cloud/azure/onyx.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/onyx.bicep` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
