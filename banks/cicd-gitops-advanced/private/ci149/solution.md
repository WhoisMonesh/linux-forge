```bash
grep -n 'LEGACY_DRIFT_CI149' /opt/gitops/argocd/frost.yaml
sed -i 's|LEGACY_DRIFT_CI149|name: frost|g' /opt/gitops/argocd/frost.yaml
cat /opt/gitops/argocd/frost.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/frost.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI149`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
