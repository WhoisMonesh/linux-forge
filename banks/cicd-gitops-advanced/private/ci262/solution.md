```bash
grep -n 'LEGACY_DRIFT_CI262' /opt/gitops/trivy/echo.yaml
sed -i 's|LEGACY_DRIFT_CI262|scan target: echo|g' /opt/gitops/trivy/echo.yaml
cat /opt/gitops/trivy/echo.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/echo.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI262`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
