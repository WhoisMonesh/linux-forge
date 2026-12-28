```bash
grep -n 'LEGACY_DRIFT_CI222' /opt/gitops/flux/lattice.yaml
sed -i 's|LEGACY_DRIFT_CI222|name: lattice|g' /opt/gitops/flux/lattice.yaml
cat /opt/gitops/flux/lattice.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/lattice.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI222`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
