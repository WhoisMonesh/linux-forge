```bash
grep -n 'LEGACY_DRIFT_CI123' /opt/gitops/argocd/gamma.yaml
sed -i 's|LEGACY_DRIFT_CI123|name: gamma|g' /opt/gitops/argocd/gamma.yaml
cat /opt/gitops/argocd/gamma.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/gamma.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI123`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
