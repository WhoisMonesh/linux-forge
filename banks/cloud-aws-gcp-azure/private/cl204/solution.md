```bash
grep -n 'LEGACY_DRIFT_CL204' /opt/cloud/azure/ember.bicep
sed -i 's|LEGACY_DRIFT_CL204|stgemberlf|g' /opt/cloud/azure/ember.bicep
cat /opt/cloud/azure/ember.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/ember.bicep` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL204`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
