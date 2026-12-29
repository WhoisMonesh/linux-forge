```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/azure/matrix.bicep
sed -i 's|temp-lifecycle-rule|stgmatrixlf|g' /opt/cloud/azure/matrix.bicep
cat /opt/cloud/azure/matrix.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/matrix.bicep` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
