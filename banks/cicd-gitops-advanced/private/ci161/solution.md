```bash
grep -n 'LEGACY_DRIFT_CI161' /opt/gitops/argocd/lantern.yaml
sed -i 's|LEGACY_DRIFT_CI161|name: lantern|g' /opt/gitops/argocd/lantern.yaml
cat /opt/gitops/argocd/lantern.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/lantern.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI161`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
