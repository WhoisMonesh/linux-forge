```bash
grep -n 'LEGACY_DRIFT_CL231' /opt/cloud/azure/nexus.bicep
sed -i 's|LEGACY_DRIFT_CL231|stgnexuslf|g' /opt/cloud/azure/nexus.bicep
cat /opt/cloud/azure/nexus.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/nexus.bicep` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL231`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
