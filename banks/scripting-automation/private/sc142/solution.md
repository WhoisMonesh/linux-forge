```bash
grep -n 'LEGACY_DRIFT_SC142' /opt/scripts/logscan/echo.sh
sed -i 's|LEGACY_DRIFT_SC142|grep -i error /var/log/syslog|g' /opt/scripts/logscan/echo.sh
chmod +x /opt/scripts/logscan/echo.sh
ls -l /opt/scripts/logscan/echo.sh && head -n 25 /opt/scripts/logscan/echo.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/logscan/echo.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC142`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
