```bash
grep -n 'legacy_runner_stage' /opt/gitops/argocd/lattice.yaml
sed -i 's|legacy_runner_stage|name: lattice|g' /opt/gitops/argocd/lattice.yaml
cat /opt/gitops/argocd/lattice.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/lattice.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
