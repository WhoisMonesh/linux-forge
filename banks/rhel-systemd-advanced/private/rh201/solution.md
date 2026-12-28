```bash
grep -n 'LEGACY_DRIFT_RH201' /etc/tmpfiles.d/cache.conf
sed -i 's|LEGACY_DRIFT_RH201|/run/cache|g' /etc/tmpfiles.d/cache.conf
cat /etc/tmpfiles.d/cache.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/cache.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH201`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
