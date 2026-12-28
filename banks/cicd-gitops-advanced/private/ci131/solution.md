```bash
grep -n 'LEGACY_DRIFT_CI131' /opt/gitops/argocd/beacon.yaml
sed -i 's|LEGACY_DRIFT_CI131|name: beacon|g' /opt/gitops/argocd/beacon.yaml
cat /opt/gitops/argocd/beacon.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/beacon.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI131`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
