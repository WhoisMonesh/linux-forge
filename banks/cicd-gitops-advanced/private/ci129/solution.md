```bash
grep -n 'LEGACY_DRIFT_CI129' /opt/gitops/argocd/apex.yaml
sed -i 's|LEGACY_DRIFT_CI129|name: apex|g' /opt/gitops/argocd/apex.yaml
cat /opt/gitops/argocd/apex.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/apex.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI129`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
