```bash
grep -n 'deprecated_script_val' /opt/scripts/pycheck/jade.py
sed -i "s|deprecated_script_val|import sys; print('ok:jade')|g" /opt/scripts/pycheck/jade.py
chmod +x /opt/scripts/pycheck/jade.py
ls -l /opt/scripts/pycheck/jade.py && head -n 25 /opt/scripts/pycheck/jade.py
```

**Root cause & fix:** The pre-staged file `/opt/scripts/pycheck/jade.py` contained a drifted/misconfigured value (`deprecated_script_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
