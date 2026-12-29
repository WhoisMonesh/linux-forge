```bash
grep -n 'deprecated_ci_target' /opt/gitops/flux/echo.yaml
sed -i 's|deprecated_ci_target|name: echo|g' /opt/gitops/flux/echo.yaml
cat /opt/gitops/flux/echo.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/echo.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
