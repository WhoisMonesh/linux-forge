```bash
grep -n 'LEGACY_DRIFT_CL211' /opt/cloud/azure/glide.bicep
sed -i 's|LEGACY_DRIFT_CL211|stgglidelf|g' /opt/cloud/azure/glide.bicep
cat /opt/cloud/azure/glide.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/glide.bicep` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL211`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
