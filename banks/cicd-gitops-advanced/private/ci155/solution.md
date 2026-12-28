```bash
grep -n 'LEGACY_DRIFT_CI155' /opt/gitops/argocd/horizon.yaml
sed -i 's|LEGACY_DRIFT_CI155|name: horizon|g' /opt/gitops/argocd/horizon.yaml
cat /opt/gitops/argocd/horizon.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/horizon.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI155`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
