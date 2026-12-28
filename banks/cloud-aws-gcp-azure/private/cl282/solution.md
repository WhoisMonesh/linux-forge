```bash
grep -n 'LEGACY_DRIFT_CL282' /opt/cloud/cloud-init/lattice.yaml
sed -i 's|LEGACY_DRIFT_CL282|hostname: lattice-node|g' /opt/cloud/cloud-init/lattice.yaml
cat /opt/cloud/cloud-init/lattice.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/lattice.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL282`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
