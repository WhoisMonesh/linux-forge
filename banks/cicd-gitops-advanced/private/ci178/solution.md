```bash
grep -n 'LEGACY_DRIFT_CI178' /opt/gitops/argocd/origin.yaml
sed -i 's|LEGACY_DRIFT_CI178|name: origin|g' /opt/gitops/argocd/origin.yaml
cat /opt/gitops/argocd/origin.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/origin.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI178`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
