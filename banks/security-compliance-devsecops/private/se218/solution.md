```bash
grep -n 'LEGACY_DRIFT_SE218' /etc/apparmor.d/local/etl
sed -i 's|LEGACY_DRIFT_SE218|/usr/local/bin/etl|g' /etc/apparmor.d/local/etl
cat /etc/apparmor.d/local/etl
```

**Root cause & fix:** The pre-staged file `/etc/apparmor.d/local/etl` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE218`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
