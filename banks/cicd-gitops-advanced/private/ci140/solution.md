```bash
grep -n 'LEGACY_DRIFT_CI140' /opt/gitops/argocd/crown.yaml
sed -i 's|LEGACY_DRIFT_CI140|name: crown|g' /opt/gitops/argocd/crown.yaml
cat /opt/gitops/argocd/crown.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/crown.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI140`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
