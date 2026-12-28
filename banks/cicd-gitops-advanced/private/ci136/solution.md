```bash
grep -n 'LEGACY_DRIFT_CI136' /opt/gitops/argocd/cloud.yaml
sed -i 's|LEGACY_DRIFT_CI136|name: cloud|g' /opt/gitops/argocd/cloud.yaml
cat /opt/gitops/argocd/cloud.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/cloud.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI136`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
