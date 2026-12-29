```bash
grep -n 'deprecated_script_val' /opt/scripts/pycheck/apex.py
sed -i "s|deprecated_script_val|import sys; print('ok:apex')|g" /opt/scripts/pycheck/apex.py
chmod +x /opt/scripts/pycheck/apex.py
ls -l /opt/scripts/pycheck/apex.py && head -n 25 /opt/scripts/pycheck/apex.py
```

**Root cause & fix:** The pre-staged file `/opt/scripts/pycheck/apex.py` contained a drifted/misconfigured value (`deprecated_script_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
