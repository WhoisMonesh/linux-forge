```bash
grep -n 'LEGACY_DRIFT_CL195' /opt/cloud/azure/cipher.bicep
sed -i 's|LEGACY_DRIFT_CL195|stgcipherlf|g' /opt/cloud/azure/cipher.bicep
cat /opt/cloud/azure/cipher.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/cipher.bicep` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL195`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
