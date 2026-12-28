```bash
grep -n 'LEGACY_DRIFT_CL237' /opt/cloud/azure/orbit.bicep
sed -i 's|LEGACY_DRIFT_CL237|stgorbitlf|g' /opt/cloud/azure/orbit.bicep
cat /opt/cloud/azure/orbit.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/orbit.bicep` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL237`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
