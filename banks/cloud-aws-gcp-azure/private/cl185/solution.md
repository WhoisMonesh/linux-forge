```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/azure/epsilon.bicep
sed -i 's|temp-lifecycle-rule|stgepsilonlf|g' /opt/cloud/azure/epsilon.bicep
cat /opt/cloud/azure/epsilon.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/epsilon.bicep` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
