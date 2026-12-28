```bash
grep -n 'LEGACY_DRIFT_CI157' /opt/gitops/argocd/jade.yaml
sed -i 's|LEGACY_DRIFT_CI157|name: jade|g' /opt/gitops/argocd/jade.yaml
cat /opt/gitops/argocd/jade.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/jade.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI157`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
