```bash
grep -n 'LEGACY_DRIFT_CI134' /opt/gitops/argocd/cedar.yaml
sed -i 's|LEGACY_DRIFT_CI134|name: cedar|g' /opt/gitops/argocd/cedar.yaml
cat /opt/gitops/argocd/cedar.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/cedar.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI134`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
