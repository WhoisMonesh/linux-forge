```bash
grep -n 'LEGACY_DRIFT_CI164' /opt/gitops/argocd/lens.yaml
sed -i 's|LEGACY_DRIFT_CI164|name: lens|g' /opt/gitops/argocd/lens.yaml
cat /opt/gitops/argocd/lens.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/lens.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI164`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
