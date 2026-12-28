```bash
grep -n 'LEGACY_DRIFT_DB185' /etc/rabbitmq/conf.d/geo.conf
sed -i 's|LEGACY_DRIFT_DB185|listeners.tcp.default = 5672|g' /etc/rabbitmq/conf.d/geo.conf
cat /etc/rabbitmq/conf.d/geo.conf
```

**Root cause & fix:** The pre-staged file `/etc/rabbitmq/conf.d/geo.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB185`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
