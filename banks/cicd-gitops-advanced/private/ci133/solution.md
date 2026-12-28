```bash
grep -n 'LEGACY_DRIFT_CI133' /opt/gitops/argocd/carbon.yaml
sed -i 's|LEGACY_DRIFT_CI133|name: carbon|g' /opt/gitops/argocd/carbon.yaml
cat /opt/gitops/argocd/carbon.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/carbon.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI133`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
