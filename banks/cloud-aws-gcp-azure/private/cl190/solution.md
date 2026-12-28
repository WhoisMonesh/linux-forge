```bash
grep -n 'LEGACY_DRIFT_CL190' /opt/cloud/azure/atlas.bicep
sed -i 's|LEGACY_DRIFT_CL190|stgatlaslf|g' /opt/cloud/azure/atlas.bicep
cat /opt/cloud/azure/atlas.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/atlas.bicep` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL190`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
