```bash
grep -n 'LEGACY_DRIFT_CI159' /opt/gitops/argocd/kernel.yaml
sed -i 's|LEGACY_DRIFT_CI159|name: kernel|g' /opt/gitops/argocd/kernel.yaml
cat /opt/gitops/argocd/kernel.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/kernel.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI159`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
