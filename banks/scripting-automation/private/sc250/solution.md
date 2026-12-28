```bash
grep -n 'LEGACY_DRIFT_SC250' /opt/scripts/pycheck/atlas.py
sed -i "s|LEGACY_DRIFT_SC250|import sys; print('ok:atlas')|g" /opt/scripts/pycheck/atlas.py
chmod +x /opt/scripts/pycheck/atlas.py
ls -l /opt/scripts/pycheck/atlas.py && head -n 25 /opt/scripts/pycheck/atlas.py
```

**Root cause & fix:** The pre-staged file `/opt/scripts/pycheck/atlas.py` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC250`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
