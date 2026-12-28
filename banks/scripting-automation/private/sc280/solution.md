```bash
grep -n 'LEGACY_DRIFT_SC280' /opt/scripts/pycheck/kite.py
sed -i "s|LEGACY_DRIFT_SC280|import sys; print('ok:kite')|g" /opt/scripts/pycheck/kite.py
chmod +x /opt/scripts/pycheck/kite.py
ls -l /opt/scripts/pycheck/kite.py && head -n 25 /opt/scripts/pycheck/kite.py
```

**Root cause & fix:** The pre-staged file `/opt/scripts/pycheck/kite.py` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC280`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
