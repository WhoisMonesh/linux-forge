```bash
grep -n 'LEGACY_DRIFT_CI137' /opt/gitops/argocd/cobalt.yaml
sed -i 's|LEGACY_DRIFT_CI137|name: cobalt|g' /opt/gitops/argocd/cobalt.yaml
cat /opt/gitops/argocd/cobalt.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/cobalt.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI137`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
