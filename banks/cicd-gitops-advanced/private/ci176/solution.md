```bash
grep -n 'LEGACY_DRIFT_CI176' /opt/gitops/argocd/onyx.yaml
sed -i 's|LEGACY_DRIFT_CI176|name: onyx|g' /opt/gitops/argocd/onyx.yaml
cat /opt/gitops/argocd/onyx.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/onyx.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI176`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
