```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/azure/nexus.bicep
sed -i 's|temp-lifecycle-rule|stgnexuslf|g' /opt/cloud/azure/nexus.bicep
cat /opt/cloud/azure/nexus.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/nexus.bicep` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
