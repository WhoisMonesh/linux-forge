```bash
grep -n 'LEGACY_PROBE_CMD_sc022' /opt/scripts/healthcheck/echo.sh
sed -i 's|LEGACY_PROBE_CMD_sc022|curl -sf http://localhost/healthz|g' /opt/scripts/healthcheck/echo.sh
chmod +x /opt/scripts/healthcheck/echo.sh
ls -l /opt/scripts/healthcheck/echo.sh && head -n 25 /opt/scripts/healthcheck/echo.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/healthcheck/echo.sh` contained a drifted/misconfigured value (`LEGACY_PROBE_CMD_sc022`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
