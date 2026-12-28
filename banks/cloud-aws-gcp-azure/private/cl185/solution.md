```bash
grep -n 'LEGACY_DRIFT_CL185' /opt/cloud/azure/epsilon.bicep
sed -i 's|LEGACY_DRIFT_CL185|stgepsilonlf|g' /opt/cloud/azure/epsilon.bicep
cat /opt/cloud/azure/epsilon.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/epsilon.bicep` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL185`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
