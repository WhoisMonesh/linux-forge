```bash
grep -n 'LEGACY_DRIFT_CI148' /opt/gitops/argocd/forge.yaml
sed -i 's|LEGACY_DRIFT_CI148|name: forge|g' /opt/gitops/argocd/forge.yaml
cat /opt/gitops/argocd/forge.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/forge.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI148`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
