```bash
grep -n 'LEGACY_DRIFT_CI169' /opt/gitops/argocd/mesh.yaml
sed -i 's|LEGACY_DRIFT_CI169|name: mesh|g' /opt/gitops/argocd/mesh.yaml
cat /opt/gitops/argocd/mesh.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/mesh.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI169`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
