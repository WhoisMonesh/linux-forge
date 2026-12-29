```bash
grep -n 'deprecated_ci_target' /opt/gitops/argocd/echo.yaml
sed -i 's|deprecated_ci_target|name: echo|g' /opt/gitops/argocd/echo.yaml
cat /opt/gitops/argocd/echo.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/echo.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
