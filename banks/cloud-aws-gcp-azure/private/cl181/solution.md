```bash
grep -n 'LEGACY_DRIFT_CL181' /opt/cloud/azure/alpha.bicep
sed -i 's|LEGACY_DRIFT_CL181|stgalphalf|g' /opt/cloud/azure/alpha.bicep
cat /opt/cloud/azure/alpha.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/alpha.bicep` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL181`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
