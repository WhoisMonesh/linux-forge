```bash
grep -n 'LEGACY_DRIFT_CL233' /opt/cloud/azure/node.bicep
sed -i 's|LEGACY_DRIFT_CL233|stgnodelf|g' /opt/cloud/azure/node.bicep
cat /opt/cloud/azure/node.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/node.bicep` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL233`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
