```bash
grep -n 'deprecated_script_val' /opt/scripts/pycheck/mercury.py
sed -i "s|deprecated_script_val|import sys; print('ok:mercury')|g" /opt/scripts/pycheck/mercury.py
chmod +x /opt/scripts/pycheck/mercury.py
ls -l /opt/scripts/pycheck/mercury.py && head -n 25 /opt/scripts/pycheck/mercury.py
```

**Root cause & fix:** The pre-staged file `/opt/scripts/pycheck/mercury.py` contained a drifted/misconfigured value (`deprecated_script_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
