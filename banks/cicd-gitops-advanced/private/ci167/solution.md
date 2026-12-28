```bash
grep -n 'LEGACY_DRIFT_CI167' /opt/gitops/argocd/meadow.yaml
sed -i 's|LEGACY_DRIFT_CI167|name: meadow|g' /opt/gitops/argocd/meadow.yaml
cat /opt/gitops/argocd/meadow.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/meadow.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI167`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
