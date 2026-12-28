```bash
grep -n 'LEGACY_DRIFT_CI153' /opt/gitops/argocd/harbor.yaml
sed -i 's|LEGACY_DRIFT_CI153|name: harbor|g' /opt/gitops/argocd/harbor.yaml
cat /opt/gitops/argocd/harbor.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/harbor.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI153`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
