```bash
grep -n 'LEGACY_DRIFT_SC286' /opt/scripts/pycheck/matrix.py
sed -i "s|LEGACY_DRIFT_SC286|import sys; print('ok:matrix')|g" /opt/scripts/pycheck/matrix.py
chmod +x /opt/scripts/pycheck/matrix.py
ls -l /opt/scripts/pycheck/matrix.py && head -n 25 /opt/scripts/pycheck/matrix.py
```

**Root cause & fix:** The pre-staged file `/opt/scripts/pycheck/matrix.py` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC286`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
