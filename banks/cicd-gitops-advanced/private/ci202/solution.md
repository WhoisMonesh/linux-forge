```bash
grep -n 'legacy_runner_stage' /opt/gitops/flux/echo.yaml
sed -i 's|legacy_runner_stage|name: echo|g' /opt/gitops/flux/echo.yaml
cat /opt/gitops/flux/echo.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/echo.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
