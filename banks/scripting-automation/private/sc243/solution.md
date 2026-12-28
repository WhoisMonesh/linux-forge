```bash
grep -n 'LEGACY_DRIFT_SC243' /opt/scripts/pycheck/gamma.py
sed -i "s|LEGACY_DRIFT_SC243|import sys; print('ok:gamma')|g" /opt/scripts/pycheck/gamma.py
chmod +x /opt/scripts/pycheck/gamma.py
ls -l /opt/scripts/pycheck/gamma.py && head -n 25 /opt/scripts/pycheck/gamma.py
```

**Root cause & fix:** The pre-staged file `/opt/scripts/pycheck/gamma.py` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC243`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
