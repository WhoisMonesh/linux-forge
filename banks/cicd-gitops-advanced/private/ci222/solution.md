```bash
grep -n 'legacy_runner_stage' /opt/gitops/flux/lattice.yaml
sed -i 's|legacy_runner_stage|name: lattice|g' /opt/gitops/flux/lattice.yaml
cat /opt/gitops/flux/lattice.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/lattice.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
