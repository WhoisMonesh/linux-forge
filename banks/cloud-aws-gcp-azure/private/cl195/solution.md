```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/azure/cipher.bicep
sed -i 's|temp-lifecycle-rule|stgcipherlf|g' /opt/cloud/azure/cipher.bicep
cat /opt/cloud/azure/cipher.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/cipher.bicep` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
