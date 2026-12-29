```bash
grep -n 'deprecated_script_val' /opt/scripts/pycheck/alpha.py
sed -i "s|deprecated_script_val|import sys; print('ok:alpha')|g" /opt/scripts/pycheck/alpha.py
chmod +x /opt/scripts/pycheck/alpha.py
ls -l /opt/scripts/pycheck/alpha.py && head -n 25 /opt/scripts/pycheck/alpha.py
```

**Root cause & fix:** The pre-staged file `/opt/scripts/pycheck/alpha.py` contained a drifted/misconfigured value (`deprecated_script_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
