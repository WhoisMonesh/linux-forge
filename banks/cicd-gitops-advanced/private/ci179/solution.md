```bash
grep -n 'LEGACY_DRIFT_CI179' /opt/gitops/argocd/oxide.yaml
sed -i 's|LEGACY_DRIFT_CI179|name: oxide|g' /opt/gitops/argocd/oxide.yaml
cat /opt/gitops/argocd/oxide.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/oxide.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI179`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
