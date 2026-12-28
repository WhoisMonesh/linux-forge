```bash
grep -n 'LEGACY_DRIFT_CI130' /opt/gitops/argocd/atlas.yaml
sed -i 's|LEGACY_DRIFT_CI130|name: atlas|g' /opt/gitops/argocd/atlas.yaml
cat /opt/gitops/argocd/atlas.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/atlas.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI130`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
