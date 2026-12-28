```bash
grep -n 'LEGACY_DRIFT_CI156' /opt/gitops/argocd/iron.yaml
sed -i 's|LEGACY_DRIFT_CI156|name: iron|g' /opt/gitops/argocd/iron.yaml
cat /opt/gitops/argocd/iron.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/iron.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI156`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
