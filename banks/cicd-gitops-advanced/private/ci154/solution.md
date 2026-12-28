```bash
grep -n 'LEGACY_DRIFT_CI154' /opt/gitops/argocd/helix.yaml
sed -i 's|LEGACY_DRIFT_CI154|name: helix|g' /opt/gitops/argocd/helix.yaml
cat /opt/gitops/argocd/helix.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/helix.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI154`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
