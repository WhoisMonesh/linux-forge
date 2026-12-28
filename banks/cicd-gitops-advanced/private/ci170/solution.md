```bash
grep -n 'LEGACY_DRIFT_CI170' /opt/gitops/argocd/meteor.yaml
sed -i 's|LEGACY_DRIFT_CI170|name: meteor|g' /opt/gitops/argocd/meteor.yaml
cat /opt/gitops/argocd/meteor.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/meteor.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI170`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
