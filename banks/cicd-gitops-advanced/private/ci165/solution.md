```bash
grep -n 'LEGACY_DRIFT_CI165' /opt/gitops/argocd/lunar.yaml
sed -i 's|LEGACY_DRIFT_CI165|name: lunar|g' /opt/gitops/argocd/lunar.yaml
cat /opt/gitops/argocd/lunar.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/lunar.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI165`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
