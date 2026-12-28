```bash
grep -n 'LEGACY_DRIFT_CL262' /opt/cloud/cloud-init/echo.yaml
sed -i 's|LEGACY_DRIFT_CL262|hostname: echo-node|g' /opt/cloud/cloud-init/echo.yaml
cat /opt/cloud/cloud-init/echo.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/echo.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL262`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
