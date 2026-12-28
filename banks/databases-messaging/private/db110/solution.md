```bash
grep -n 'LEGACY_DRIFT_DB110' /etc/redis/conf.d/booking.conf
sed -i 's|LEGACY_DRIFT_DB110|bind 127.0.0.1|g' /etc/redis/conf.d/booking.conf
cat /etc/redis/conf.d/booking.conf
```

**Root cause & fix:** The pre-staged file `/etc/redis/conf.d/booking.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB110`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
