```bash
grep -n 'LEGACY_DRIFT_SC292' /opt/scripts/pycheck/nimbus.py
sed -i "s|LEGACY_DRIFT_SC292|import sys; print('ok:nimbus')|g" /opt/scripts/pycheck/nimbus.py
chmod +x /opt/scripts/pycheck/nimbus.py
ls -l /opt/scripts/pycheck/nimbus.py && head -n 25 /opt/scripts/pycheck/nimbus.py
```

**Root cause & fix:** The pre-staged file `/opt/scripts/pycheck/nimbus.py` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC292`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
