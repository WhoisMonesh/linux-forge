```bash
grep -n 'LEGACY_DRIFT_DB200' /etc/rabbitmq/conf.d/loyalty.conf
sed -i 's|LEGACY_DRIFT_DB200|listeners.tcp.default = 5672|g' /etc/rabbitmq/conf.d/loyalty.conf
cat /etc/rabbitmq/conf.d/loyalty.conf
```

**Root cause & fix:** The pre-staged file `/etc/rabbitmq/conf.d/loyalty.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB200`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
