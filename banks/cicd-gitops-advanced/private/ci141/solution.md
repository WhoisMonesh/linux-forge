```bash
grep -n 'LEGACY_DRIFT_CI141' /opt/gitops/argocd/drift.yaml
sed -i 's|LEGACY_DRIFT_CI141|name: drift|g' /opt/gitops/argocd/drift.yaml
cat /opt/gitops/argocd/drift.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/drift.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI141`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
