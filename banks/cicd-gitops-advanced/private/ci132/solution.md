```bash
grep -n 'LEGACY_DRIFT_CI132' /opt/gitops/argocd/bridge.yaml
sed -i 's|LEGACY_DRIFT_CI132|name: bridge|g' /opt/gitops/argocd/bridge.yaml
cat /opt/gitops/argocd/bridge.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/bridge.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI132`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
