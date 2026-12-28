```bash
grep -n 'LEGACY_DRIFT_CI158' /opt/gitops/argocd/jet.yaml
sed -i 's|LEGACY_DRIFT_CI158|name: jet|g' /opt/gitops/argocd/jet.yaml
cat /opt/gitops/argocd/jet.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/jet.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI158`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
