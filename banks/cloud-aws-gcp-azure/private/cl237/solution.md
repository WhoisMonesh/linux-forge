```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/azure/orbit.bicep
sed -i 's|temp-lifecycle-rule|stgorbitlf|g' /opt/cloud/azure/orbit.bicep
cat /opt/cloud/azure/orbit.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/orbit.bicep` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
