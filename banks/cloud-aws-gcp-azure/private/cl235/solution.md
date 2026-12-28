```bash
grep -n 'LEGACY_DRIFT_CL235' /opt/cloud/azure/oasis.bicep
sed -i 's|LEGACY_DRIFT_CL235|stgoasislf|g' /opt/cloud/azure/oasis.bicep
cat /opt/cloud/azure/oasis.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/oasis.bicep` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL235`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
