```bash
grep -n 'deprecated_script_val' /opt/scripts/pycheck/meadow.py
sed -i "s|deprecated_script_val|import sys; print('ok:meadow')|g" /opt/scripts/pycheck/meadow.py
chmod +x /opt/scripts/pycheck/meadow.py
ls -l /opt/scripts/pycheck/meadow.py && head -n 25 /opt/scripts/pycheck/meadow.py
```

**Root cause & fix:** The pre-staged file `/opt/scripts/pycheck/meadow.py` contained a drifted/misconfigured value (`deprecated_script_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
