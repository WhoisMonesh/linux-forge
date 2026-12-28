```bash
grep -n 'LEGACY_DRIFT_SC082' /opt/scripts/backup/echo.sh
sed -i 's|LEGACY_DRIFT_SC082|tar -czf /var/backups/echo.tar.gz /etc|g' /opt/scripts/backup/echo.sh
chmod +x /opt/scripts/backup/echo.sh
ls -l /opt/scripts/backup/echo.sh && head -n 25 /opt/scripts/backup/echo.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/backup/echo.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC082`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
