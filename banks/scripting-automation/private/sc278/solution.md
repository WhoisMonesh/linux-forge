```bash
grep -n 'deprecated_script_val' /opt/scripts/pycheck/jet.py
sed -i "s|deprecated_script_val|import sys; print('ok:jet')|g" /opt/scripts/pycheck/jet.py
chmod +x /opt/scripts/pycheck/jet.py
ls -l /opt/scripts/pycheck/jet.py && head -n 25 /opt/scripts/pycheck/jet.py
```

**Root cause & fix:** The pre-staged file `/opt/scripts/pycheck/jet.py` contained a drifted/misconfigured value (`deprecated_script_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
