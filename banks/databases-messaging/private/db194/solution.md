```bash
grep -n 'LEGACY_DRIFT_DB194' /etc/rabbitmq/conf.d/invoice.conf
sed -i 's|LEGACY_DRIFT_DB194|listeners.tcp.default = 5672|g' /etc/rabbitmq/conf.d/invoice.conf
cat /etc/rabbitmq/conf.d/invoice.conf
```

**Root cause & fix:** The pre-staged file `/etc/rabbitmq/conf.d/invoice.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB194`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
