```bash
grep -n 'LEGACY_DRIFT_CI126' /opt/gitops/argocd/zeta.yaml
sed -i 's|LEGACY_DRIFT_CI126|name: zeta|g' /opt/gitops/argocd/zeta.yaml
cat /opt/gitops/argocd/zeta.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/zeta.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI126`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
