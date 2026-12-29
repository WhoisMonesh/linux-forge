```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/azure/lattice.bicep
sed -i 's|temp-lifecycle-rule|stglatticelf|g' /opt/cloud/azure/lattice.bicep
cat /opt/cloud/azure/lattice.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/lattice.bicep` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
