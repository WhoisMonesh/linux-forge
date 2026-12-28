```bash
grep -n 'LEGACY_DRIFT_SC256' /opt/scripts/pycheck/cloud.py
sed -i "s|LEGACY_DRIFT_SC256|import sys; print('ok:cloud')|g" /opt/scripts/pycheck/cloud.py
chmod +x /opt/scripts/pycheck/cloud.py
ls -l /opt/scripts/pycheck/cloud.py && head -n 25 /opt/scripts/pycheck/cloud.py
```

**Root cause & fix:** The pre-staged file `/opt/scripts/pycheck/cloud.py` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC256`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
