```bash
grep -n 'LEGACY_DRIFT_CI172' /opt/gitops/argocd/nimbus.yaml
sed -i 's|LEGACY_DRIFT_CI172|name: nimbus|g' /opt/gitops/argocd/nimbus.yaml
cat /opt/gitops/argocd/nimbus.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/nimbus.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI172`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
