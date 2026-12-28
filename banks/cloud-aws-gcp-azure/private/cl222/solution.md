```bash
grep -n 'LEGACY_DRIFT_CL222' /opt/cloud/azure/lattice.bicep
sed -i 's|LEGACY_DRIFT_CL222|stglatticelf|g' /opt/cloud/azure/lattice.bicep
cat /opt/cloud/azure/lattice.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/lattice.bicep` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL222`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
