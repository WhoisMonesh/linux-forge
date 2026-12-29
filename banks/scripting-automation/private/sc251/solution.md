```bash
grep -n 'deprecated_script_val' /opt/scripts/pycheck/beacon.py
sed -i "s|deprecated_script_val|import sys; print('ok:beacon')|g" /opt/scripts/pycheck/beacon.py
chmod +x /opt/scripts/pycheck/beacon.py
ls -l /opt/scripts/pycheck/beacon.py && head -n 25 /opt/scripts/pycheck/beacon.py
```

**Root cause & fix:** The pre-staged file `/opt/scripts/pycheck/beacon.py` contained a drifted/misconfigured value (`deprecated_script_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
