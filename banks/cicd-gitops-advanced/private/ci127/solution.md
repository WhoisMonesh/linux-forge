```bash
grep -n 'LEGACY_DRIFT_CI127' /opt/gitops/argocd/theta.yaml
sed -i 's|LEGACY_DRIFT_CI127|name: theta|g' /opt/gitops/argocd/theta.yaml
cat /opt/gitops/argocd/theta.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/theta.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI127`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
