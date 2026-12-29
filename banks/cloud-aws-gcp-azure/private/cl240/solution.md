```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/azure/peak.bicep
sed -i 's|temp-lifecycle-rule|stgpeaklf|g' /opt/cloud/azure/peak.bicep
cat /opt/cloud/azure/peak.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/peak.bicep` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
