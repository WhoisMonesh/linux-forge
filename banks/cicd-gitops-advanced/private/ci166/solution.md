```bash
grep -n 'LEGACY_DRIFT_CI166' /opt/gitops/argocd/matrix.yaml
sed -i 's|LEGACY_DRIFT_CI166|name: matrix|g' /opt/gitops/argocd/matrix.yaml
cat /opt/gitops/argocd/matrix.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/matrix.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI166`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
