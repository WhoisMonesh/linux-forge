```bash
grep -n 'LEGACY_DRIFT_CI121' /opt/gitops/argocd/alpha.yaml
sed -i 's|LEGACY_DRIFT_CI121|name: alpha|g' /opt/gitops/argocd/alpha.yaml
cat /opt/gitops/argocd/alpha.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/alpha.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI121`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
