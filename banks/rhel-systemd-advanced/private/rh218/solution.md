```bash
grep -n 'LEGACY_DRIFT_RH218' /etc/tmpfiles.d/etl.conf
sed -i 's|LEGACY_DRIFT_RH218|/run/etl|g' /etc/tmpfiles.d/etl.conf
cat /etc/tmpfiles.d/etl.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/etl.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH218`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
