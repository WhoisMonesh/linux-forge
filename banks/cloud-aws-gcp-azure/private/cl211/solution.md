```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/azure/glide.bicep
sed -i 's|temp-lifecycle-rule|stgglidelf|g' /opt/cloud/azure/glide.bicep
cat /opt/cloud/azure/glide.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/glide.bicep` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
