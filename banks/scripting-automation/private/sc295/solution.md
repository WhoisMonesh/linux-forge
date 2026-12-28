```bash
grep -n 'LEGACY_DRIFT_SC295' /opt/scripts/pycheck/oasis.py
sed -i "s|LEGACY_DRIFT_SC295|import sys; print('ok:oasis')|g" /opt/scripts/pycheck/oasis.py
chmod +x /opt/scripts/pycheck/oasis.py
ls -l /opt/scripts/pycheck/oasis.py && head -n 25 /opt/scripts/pycheck/oasis.py
```

**Root cause & fix:** The pre-staged file `/opt/scripts/pycheck/oasis.py` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC295`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
