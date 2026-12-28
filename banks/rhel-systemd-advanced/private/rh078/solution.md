```bash
grep -n 'LEGACY_DRIFT_RH078' /etc/systemd/system/watch-calc.path
sed -i 's|LEGACY_DRIFT_RH078|PathChanged=/opt/watch/calc|g' /etc/systemd/system/watch-calc.path
cat /etc/systemd/system/watch-calc.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-calc.path` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH078`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
