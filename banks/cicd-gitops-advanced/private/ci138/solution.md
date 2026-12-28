```bash
grep -n 'LEGACY_DRIFT_CI138' /opt/gitops/argocd/comet.yaml
sed -i 's|LEGACY_DRIFT_CI138|name: comet|g' /opt/gitops/argocd/comet.yaml
cat /opt/gitops/argocd/comet.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/comet.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI138`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
