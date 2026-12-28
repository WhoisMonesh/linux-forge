```bash
grep -n 'LEGACY_DRIFT_SC241' /opt/scripts/pycheck/alpha.py
sed -i "s|LEGACY_DRIFT_SC241|import sys; print('ok:alpha')|g" /opt/scripts/pycheck/alpha.py
chmod +x /opt/scripts/pycheck/alpha.py
ls -l /opt/scripts/pycheck/alpha.py && head -n 25 /opt/scripts/pycheck/alpha.py
```

**Root cause & fix:** The pre-staged file `/opt/scripts/pycheck/alpha.py` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC241`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
