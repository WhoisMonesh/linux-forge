```bash
grep -n 'LEGACY_DRIFT_CL236' /opt/cloud/azure/onyx.bicep
sed -i 's|LEGACY_DRIFT_CL236|stgonyxlf|g' /opt/cloud/azure/onyx.bicep
cat /opt/cloud/azure/onyx.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/onyx.bicep` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL236`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
