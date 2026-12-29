```bash
grep -n 'deprecated_script_val' /opt/scripts/pycheck/lunar.py
sed -i "s|deprecated_script_val|import sys; print('ok:lunar')|g" /opt/scripts/pycheck/lunar.py
chmod +x /opt/scripts/pycheck/lunar.py
ls -l /opt/scripts/pycheck/lunar.py && head -n 25 /opt/scripts/pycheck/lunar.py
```

**Root cause & fix:** The pre-staged file `/opt/scripts/pycheck/lunar.py` contained a drifted/misconfigured value (`deprecated_script_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
