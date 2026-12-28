```bash
grep -n 'LEGACY_DRIFT_SC262' /opt/scripts/pycheck/echo.py
sed -i "s|LEGACY_DRIFT_SC262|import sys; print('ok:echo')|g" /opt/scripts/pycheck/echo.py
chmod +x /opt/scripts/pycheck/echo.py
ls -l /opt/scripts/pycheck/echo.py && head -n 25 /opt/scripts/pycheck/echo.py
```

**Root cause & fix:** The pre-staged file `/opt/scripts/pycheck/echo.py` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC262`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
