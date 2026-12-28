```bash
grep -n 'LEGACY_DRIFT_CI151' /opt/gitops/argocd/glide.yaml
sed -i 's|LEGACY_DRIFT_CI151|name: glide|g' /opt/gitops/argocd/glide.yaml
cat /opt/gitops/argocd/glide.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/glide.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI151`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
