```bash
grep -n 'deprecated_ci_target' /opt/gitops/flux/lattice.yaml
sed -i 's|deprecated_ci_target|name: lattice|g' /opt/gitops/flux/lattice.yaml
cat /opt/gitops/flux/lattice.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/lattice.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
