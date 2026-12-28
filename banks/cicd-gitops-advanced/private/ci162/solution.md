```bash
grep -n 'LEGACY_DRIFT_CI162' /opt/gitops/argocd/lattice.yaml
sed -i 's|LEGACY_DRIFT_CI162|name: lattice|g' /opt/gitops/argocd/lattice.yaml
cat /opt/gitops/argocd/lattice.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/lattice.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI162`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
