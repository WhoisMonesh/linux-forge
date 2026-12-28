```bash
grep -n 'LEGACY_DRIFT_CL223' /opt/cloud/azure/legacy.bicep
sed -i 's|LEGACY_DRIFT_CL223|stglegacylf|g' /opt/cloud/azure/legacy.bicep
cat /opt/cloud/azure/legacy.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/legacy.bicep` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL223`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
