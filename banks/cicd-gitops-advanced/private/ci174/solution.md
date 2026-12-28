```bash
grep -n 'LEGACY_DRIFT_CI174' /opt/gitops/argocd/nova.yaml
sed -i 's|LEGACY_DRIFT_CI174|name: nova|g' /opt/gitops/argocd/nova.yaml
cat /opt/gitops/argocd/nova.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/nova.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI174`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
