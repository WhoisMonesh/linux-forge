```bash
grep -n 'LEGACY_DRIFT_CI147' /opt/gitops/argocd/flare.yaml
sed -i 's|LEGACY_DRIFT_CI147|name: flare|g' /opt/gitops/argocd/flare.yaml
cat /opt/gitops/argocd/flare.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/flare.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI147`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
