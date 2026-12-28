```bash
grep -n 'LEGACY_DRIFT_DB160' /etc/rabbitmq/conf.d/booking.conf
sed -i 's|LEGACY_DRIFT_DB160|listeners.tcp.default = 5672|g' /etc/rabbitmq/conf.d/booking.conf
cat /etc/rabbitmq/conf.d/booking.conf
```

**Root cause & fix:** The pre-staged file `/etc/rabbitmq/conf.d/booking.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB160`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
