```bash
grep -n 'LEGACY_DRIFT_CI163' /opt/gitops/argocd/legacy.yaml
sed -i 's|LEGACY_DRIFT_CI163|name: legacy|g' /opt/gitops/argocd/legacy.yaml
cat /opt/gitops/argocd/legacy.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/legacy.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI163`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
