```bash
grep -n 'LEGACY_DRIFT_CI282' /opt/gitops/trivy/lattice.yaml
sed -i 's|LEGACY_DRIFT_CI282|scan target: lattice|g' /opt/gitops/trivy/lattice.yaml
cat /opt/gitops/trivy/lattice.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/lattice.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI282`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
