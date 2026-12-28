```bash
grep -n 'LEGACY_DRIFT_CI122' /opt/gitops/argocd/beta.yaml
sed -i 's|LEGACY_DRIFT_CI122|name: beta|g' /opt/gitops/argocd/beta.yaml
cat /opt/gitops/argocd/beta.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/beta.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI122`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
