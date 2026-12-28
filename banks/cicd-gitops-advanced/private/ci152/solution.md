```bash
grep -n 'LEGACY_DRIFT_CI152' /opt/gitops/argocd/granite.yaml
sed -i 's|LEGACY_DRIFT_CI152|name: granite|g' /opt/gitops/argocd/granite.yaml
cat /opt/gitops/argocd/granite.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/granite.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI152`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
