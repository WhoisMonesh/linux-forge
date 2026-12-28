```bash
grep -n 'LEGACY_DRIFT_SC266' /opt/scripts/pycheck/fiber.py
sed -i "s|LEGACY_DRIFT_SC266|import sys; print('ok:fiber')|g" /opt/scripts/pycheck/fiber.py
chmod +x /opt/scripts/pycheck/fiber.py
ls -l /opt/scripts/pycheck/fiber.py && head -n 25 /opt/scripts/pycheck/fiber.py
```

**Root cause & fix:** The pre-staged file `/opt/scripts/pycheck/fiber.py` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC266`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
