```bash
grep -n 'LEGACY_DRIFT_RH202' /etc/tmpfiles.d/calc.conf
sed -i 's|LEGACY_DRIFT_RH202|/run/calc|g' /etc/tmpfiles.d/calc.conf
cat /etc/tmpfiles.d/calc.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/calc.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH202`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
