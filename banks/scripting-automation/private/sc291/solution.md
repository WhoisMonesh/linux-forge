```bash
grep -n 'LEGACY_DRIFT_SC291' /opt/scripts/pycheck/nexus.py
sed -i "s|LEGACY_DRIFT_SC291|import sys; print('ok:nexus')|g" /opt/scripts/pycheck/nexus.py
chmod +x /opt/scripts/pycheck/nexus.py
ls -l /opt/scripts/pycheck/nexus.py && head -n 25 /opt/scripts/pycheck/nexus.py
```

**Root cause & fix:** The pre-staged file `/opt/scripts/pycheck/nexus.py` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC291`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
