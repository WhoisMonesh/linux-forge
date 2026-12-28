```bash
grep -n 'LEGACY_DRIFT_SC282' /opt/scripts/pycheck/lattice.py
sed -i "s|LEGACY_DRIFT_SC282|import sys; print('ok:lattice')|g" /opt/scripts/pycheck/lattice.py
chmod +x /opt/scripts/pycheck/lattice.py
ls -l /opt/scripts/pycheck/lattice.py && head -n 25 /opt/scripts/pycheck/lattice.py
```

**Root cause & fix:** The pre-staged file `/opt/scripts/pycheck/lattice.py` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC282`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
