```bash
grep -n 'LEGACY_DRIFT_CI143' /opt/gitops/argocd/edge.yaml
sed -i 's|LEGACY_DRIFT_CI143|name: edge|g' /opt/gitops/argocd/edge.yaml
cat /opt/gitops/argocd/edge.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/edge.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI143`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
