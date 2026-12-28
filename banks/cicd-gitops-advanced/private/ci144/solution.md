```bash
grep -n 'LEGACY_DRIFT_CI144' /opt/gitops/argocd/ember.yaml
sed -i 's|LEGACY_DRIFT_CI144|name: ember|g' /opt/gitops/argocd/ember.yaml
cat /opt/gitops/argocd/ember.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/ember.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI144`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
