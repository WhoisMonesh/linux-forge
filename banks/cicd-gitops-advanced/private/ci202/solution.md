```bash
grep -n 'LEGACY_DRIFT_CI202' /opt/gitops/flux/echo.yaml
sed -i 's|LEGACY_DRIFT_CI202|name: echo|g' /opt/gitops/flux/echo.yaml
cat /opt/gitops/flux/echo.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/echo.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI202`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
