```bash
grep -n 'LEGACY_DRIFT_CI145' /opt/gitops/argocd/falcon.yaml
sed -i 's|LEGACY_DRIFT_CI145|name: falcon|g' /opt/gitops/argocd/falcon.yaml
cat /opt/gitops/argocd/falcon.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/falcon.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI145`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
