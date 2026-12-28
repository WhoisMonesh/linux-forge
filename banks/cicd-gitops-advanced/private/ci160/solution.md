```bash
grep -n 'LEGACY_DRIFT_CI160' /opt/gitops/argocd/kite.yaml
sed -i 's|LEGACY_DRIFT_CI160|name: kite|g' /opt/gitops/argocd/kite.yaml
cat /opt/gitops/argocd/kite.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/kite.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI160`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
