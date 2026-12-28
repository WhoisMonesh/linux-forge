```bash
grep -n 'LEGACY_DRIFT_CI173' /opt/gitops/argocd/node.yaml
sed -i 's|LEGACY_DRIFT_CI173|name: node|g' /opt/gitops/argocd/node.yaml
cat /opt/gitops/argocd/node.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/node.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI173`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
