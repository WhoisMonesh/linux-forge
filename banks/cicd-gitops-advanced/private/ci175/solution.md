```bash
grep -n 'LEGACY_DRIFT_CI175' /opt/gitops/argocd/oasis.yaml
sed -i 's|LEGACY_DRIFT_CI175|name: oasis|g' /opt/gitops/argocd/oasis.yaml
cat /opt/gitops/argocd/oasis.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/oasis.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI175`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
