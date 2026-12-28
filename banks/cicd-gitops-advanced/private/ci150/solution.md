```bash
grep -n 'LEGACY_DRIFT_CI150' /opt/gitops/argocd/fusion.yaml
sed -i 's|LEGACY_DRIFT_CI150|name: fusion|g' /opt/gitops/argocd/fusion.yaml
cat /opt/gitops/argocd/fusion.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/fusion.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI150`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
