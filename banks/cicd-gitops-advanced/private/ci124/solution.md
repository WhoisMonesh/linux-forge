```bash
grep -n 'LEGACY_DRIFT_CI124' /opt/gitops/argocd/delta.yaml
sed -i 's|LEGACY_DRIFT_CI124|name: delta|g' /opt/gitops/argocd/delta.yaml
cat /opt/gitops/argocd/delta.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/delta.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI124`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
