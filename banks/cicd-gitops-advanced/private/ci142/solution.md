```bash
grep -n 'LEGACY_DRIFT_CI142' /opt/gitops/argocd/echo.yaml
sed -i 's|LEGACY_DRIFT_CI142|name: echo|g' /opt/gitops/argocd/echo.yaml
cat /opt/gitops/argocd/echo.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/echo.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI142`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
